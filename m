From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: enable the Yama LSM
Date: Sat, 02 Apr 2016 22:25:28 +0000
Message-ID: <14392.c204812050@nixpkgs.nixlore.dev>
In-Reply-To: <14392@nixpkgs.nixlore.dev>
References: <14392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14392#issuecomment-204812050
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I choose which kernel to build/which ones do I need to test? I can try out the `nixos-rebuild build-vm` command to test in a VM.

There is a sysctl knob for the level of enforcement; here's a snippet from the kernel docs:

```
The sysctl settings (writable only with CAP_SYS_PTRACE) are:

0 - classic ptrace permissions: a process can PTRACE_ATTACH to any other
    process running under the same uid, as long as it is dumpable (i.e.
    did not transition uids, start privileged, or have called
    prctl(PR_SET_DUMPABLE...) already). Similarly, PTRACE_TRACEME is
    unchanged.

1 - restricted ptrace: a process must have a predefined relationship
    with the inferior it wants to call PTRACE_ATTACH on. By default,
    this relationship is that of only its descendants when the above
    classic criteria is also met. To change the relationship, an
    inferior can call prctl(PR_SET_PTRACER, debugger, ...) to declare
    an allowed debugger PID to call PTRACE_ATTACH on the inferior.
    Using PTRACE_TRACEME is unchanged.

2 - admin-only attach: only processes with CAP_SYS_PTRACE may use ptrace
    with PTRACE_ATTACH, or through children calling PTRACE_TRACEME.

3 - no attach: no processes may use ptrace with PTRACE_ATTACH nor via
    PTRACE_TRACEME. Once set, this sysctl value cannot be changed.

The original children-only logic was based on the restrictions in grsecurity.
```

By default, the sysctl value is set to 1, which I think is a reasonable default. For example, this means you can't start a process then separately run gdb and attach to it; you must run the process from inside gdb.

Note that we're already setting the sysctl value to 1 for GCE: https://github.com/NixOS/nixpkgs/blob/119c8f91e7f17d2cb95f42985816820600c389cf/nixos/modules/virtualisation/google-compute-image.nix#L263
