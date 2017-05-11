From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Thu, 11 May 2017 00:24:18 +0000
Message-ID: <25620.c300648507@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-300648507
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got what the error with `gluster system:: execute georep-sshkey.py node-generate .` is.

I did so by instrumenting `glusterd-geo-rep.c` so that `glusterd_op_sys_exec()` logs the stderr of programs it invokes, by adding the lines
```c
        runner_redir (&runner, STDERR_FILENO, RUN_PIPE); // nh2
```
and
```c
        do {
                ptr = fgets(buf, sizeof(buf), runner_chio (&runner, STDERR_FILENO));
                if (ptr) {
                        runner_log (&runner, "nh2 glusterd-geo-rep", GF_LOG_DEBUG, "STDERR ptr OK");
                        runner_log (&runner, "nh2 glusterd-geo-rep STDERR output", GF_LOG_DEBUG, ptr);
                } else {
                        runner_log (&runner, "nh2 glusterd-geo-rep", GF_LOG_DEBUG, "STDERR ptr NULL");
                }
        } while (ptr);
```
before their respective counterparts for stdout.

In other words, gluster 3.10.1 is discarding the stderr of failing commands in `glusterd_op_sys_exec()`.

The stderr of the failing command (`/nix/store/0h89pi4d8wchzhpzklfdlssfg7cmwhl8-glusterfs-3.10.1/libexec/glusterfs/peer_georep-sshkey.py node-generate .` in my case) when invoked by gluster is:
```
Traceback (most recent call last):
  File "/nix/store/wncl4hn1698l0m8r7hc0yg0nf3cn0bmc-glusterfs-3.10.1/libexec/glusterfs/.peer_georep-sshkey.py-wrapped", line 116, in <module>
    runcli()
  File "/nix/store/wncl4hn1698l0m8r7hc0yg0nf3cn0bmc-glusterfs-3.10.1/lib/python2.7/site-packages/gluster/cliutils/cliutils.py", line 224, in runcli
    cls.run(args)
  File "/nix/store/wncl4hn1698l0m8r7hc0yg0nf3cn0bmc-glusterfs-3.10.1/libexec/glusterfs/.peer_georep-sshkey.py-wrapped", line 75, in run
    node_output_ok(data)
  File "/nix/store/wncl4hn1698l0m8r7hc0yg0nf3cn0bmc-glusterfs-3.10.1/lib/python2.7/site-packages/gluster/cliutils/cliutils.py", line 61, in node_output_ok
    out = {"ok": True, "nodeid": get_node_uuid(), "output": message}
  File "/nix/store/wncl4hn1698l0m8r7hc0yg0nf3cn0bmc-glusterfs-3.10.1/lib/python2.7/site-packages/gluster/cliutils/cliutils.py", line 35, in get_node_uuid
    rc, out, err = execute(cmd)
  File "/nix/store/wncl4hn1698l0m8r7hc0yg0nf3cn0bmc-glusterfs-3.10.1/lib/python2.7/site-packages/gluster/cliutils/cliutils.py", line 74, in execute
    p = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
  File "/nix/store/3c598gvxavyiv2h0n2lbxgq7sf0rxf1p-python-2.7.13-env/lib/python2.7/subprocess.py", line 390, in __init__
    errread, errwrite)
  File "/nix/store/3c598gvxavyiv2h0n2lbxgq7sf0rxf1p-python-2.7.13-env/lib/python2.7/subprocess.py", line 1024, in _execute_child
    raise child_exception
OSError: [Errno 2] No such file or directory
```
When I invoke it myself, I get the expected output:
```
# /nix/store/0h89pi4d8wchzhpzklfdlssfg7cmwhl8-glusterfs-3.10.1/libexec/glusterfs/peer_georep-sshkey.py node-generate . 
{"output": {"tar_pub": "command=\"tar ${SSH_ORIGINAL_COMMAND#* }\"  ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC0YQSaD+iQbQxgWtfaiPvJ+ZKlkImZkRZg7JAQWX4lLJYLiE1GHH7nvCYrJhL1uwmdb49bCWXBjHIvfWA/HzqnK3OwxOJ5kZC8QSVNv8T2MDV60MwLrHYrJLLpoEdiDFncsH+U5jVaIyP+KJxVZzLQvBbXw8T8nnJgmaQMcBjsKINnn9/p0wLteh7njYRS8PkCYvaK3nXtjD2cfFU9PG0xdkHbgMAw2qJKdczAf6Z/uXPt29kN8DvZ1sXWOKSUkZir+Aqq685ARgeBSeZzEmHBXnylw8s1bZwhxzXUw6Li5xu7BALn+nQns0Bw6Pz4Nd3gExphRWcvmgJzPLjuHjkN root@gluster-cluster-1", "default_pub": "command=\"${exec_prefix}/libexec/glusterfs/gsyncd\"  ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDKM4ekIbV7NYnLkpsAoE70/CXb8SFt2dH6Y63Q0FLgZmG80ltMtZ0HQ+uBaUZwE+q3Eo/CcYC6UvEbbJeAAPQftD13hQQv3Jkxfg38xWYN+PXo7hxt0aDbyt+Mu5MfoVxRqC1GVGZ3ALK5eX8JDLeedKXCu3o7o/lfR8YXhEiFv2JNrt3Dd9rTYo3gyO2EpNKZy9GGu+zUjpzweb65wn3t9gJcP3sW3tvX1GUZqnyA6CqbJH7bVK+wh4erOn0aAtHk3kilIesKjtpz59hsVCqKLGtjacZqPz2WAvLUJlimKd07Oeq9HAt540V0SjXEW+c4beKuf8qgXbudt0AD9P+b root@gluster-cluster-1"}, "ok": true, "nodeid": "c2038af1-6f0f-42ca-a6fd-69d452416992"}
```
Now just need to find out why it fails when invoked by gluster.
