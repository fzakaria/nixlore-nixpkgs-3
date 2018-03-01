From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.pullImage SHA256 mismatch
Date: Thu, 01 Mar 2018 02:46:19 +0000
Message-ID: <36151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36151
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`dockerTools.pullImage` has a strange SHA256 mismatch - the SHA256 for the pulled image matches what I specify but the SHA256's it complains about is not mentioned in my Nix file (see full logs at the bottom)

### Steps to reproduce

`default.nix`:
```
let
  pkgs = import <nixpkgs> { system = "x86_64-linux"; };

  spark-driver = pkgs.dockerTools.pullImage {
    imageName = "kubespark/spark-driver";
    imageTag = "v2.2.0-kubernetes-0.5.0";
    sha256 = "7539c28c4dbfc55addf5c3f439d26b964c4b04cd780a066c708242867356eb0b";
  };
in
  pkgs.dockerTools.buildImage {
    name = "foo";
    fromImage = spark-driver;
    contents = with pkgs; [ iana-etc cacert bashInteractive coreutils curl vim ];
  }
```
Then just `nix-build`. I ran this on a macOS host but proxies through a container/VM per [this guide](https://github.com/LnL7/nix-docker#running-as-a-remote-builder), I imagine/hope this has nothing to do with the error since it is running in the container (I can confirm this).

## Technical details

For the host macOS machine:
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5788_e3013543`
 - channels(root): `"nixpkgs-18.03pre119383.eafd703a63"`
 - channels(z002qj8): `"nixpkgs-17.09-darwin-17.09pre117293.c33c5239f62"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
### Logs
```
$ ⊢ nix-build
these derivations will be built:
  /nix/store/wgcdy2l92ld68qkyxbgq2razynaqhvgr-foo-config.json.drv
  /nix/store/gnhlh5ifnplsw19ri3c1gahbx224g7rp-docker-layer-foo.drv
  /nix/store/6lmhsxhcp5srbf7nrp2vv0vrl1hwm818-runtime-deps.drv
  /nix/store/c5fm21bm6clm88cwysm38ilhb0nkw1v9-docker-image-kubespark-spark-driver-v2.2.0-kubernetes-0.5.0.tar.drv
  /nix/store/wlwd1vf996j9lsb6j42qyz1cjvs59n87-docker-image-foo.tar.gz.drv
building '/nix/store/wgcdy2l92ld68qkyxbgq2razynaqhvgr-foo-config.json.drv'...
waiting for locks or build slots...
building '/nix/store/wgcdy2l92ld68qkyxbgq2razynaqhvgr-foo-config.json.drv' on 'ssh://nix-docker'
copying 1 paths...
copying path '/nix/store/mpzss4wwp6cb7v14n0hmn3vza8iqwlfq-foo-config.json'...
building '/nix/store/gnhlh5ifnplsw19ri3c1gahbx224g7rp-docker-layer-foo.drv'...
building '/nix/store/gnhlh5ifnplsw19ri3c1gahbx224g7rp-docker-layer-foo.drv' on 'ssh://nix-docker'
Adding contents...
Adding /nix/store/cc9m1y43641d3y77mv5rcli29l6g59qs-iana-etc-20170512
Adding /nix/store/jfbxlbnplh5d68m2rmvi97fdq1y89gvn-nss-cacert-3.32.1
Adding /nix/store/8lhnq6nri0vz8cfqilnh79p7h320p59q-bash-4.4-p12
Adding /nix/store/8yd19hm3gq4vs4hwp6s2ydhzff5cnnv5-coreutils-8.28
Adding /nix/store/mpd6cwx0g42cafj9mhxylfxiby6wyran-curl-7.56.1-bin
Adding /nix/store/bdirh5rzjqri8pw5whjvshjfzfgr817c-vim-8.0.1257
Packing layer...
Computing layer checksum...
Finished building layer 'foo'
copying 1 paths...
copying path '/nix/store/3fchks31b5879b6fn436l51ykdvnckpf-docker-layer-foo'...
building '/nix/store/6lmhsxhcp5srbf7nrp2vv0vrl1hwm818-runtime-deps.drv'...
building '/nix/store/6lmhsxhcp5srbf7nrp2vv0vrl1hwm818-runtime-deps.drv' on 'ssh://nix-docker'
copying 1 paths...
copying path '/nix/store/3ddlfwghipy6175fb7lqb008lrcgxcdy-runtime-deps'...
building '/nix/store/c5fm21bm6clm88cwysm38ilhb0nkw1v9-docker-image-kubespark-spark-driver-v2.2.0-kubernetes-0.5.0.tar.drv'...
building '/nix/store/c5fm21bm6clm88cwysm38ilhb0nkw1v9-docker-image-kubespark-spark-driver-v2.2.0-kubernetes-0.5.0.tar.drv' on 'ssh://nix-docker'
Formatting '/nix/store/p9cqf1v7y7m6lyn1q1fjc60cmj2kdhkp-docker-image-kubespark-spark-driver-v2.2.0-kubernetes-0.5.0.tar/disk-image.qcow2', fmt=qcow2 size=2147483648 cluster_size=65536 lazy_refcounts=off refcount_bits=16
loading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/q6d8p73hyc3kg9bp5yd4a8qqdmgk2cvd-vm-run-stage2)
hwclock: Cannot access the Hardware Clock via any known method.
hwclock: Use the --debug option to see the details of our search for an access method.
mke2fs 1.43.7 (16-Oct-2017)
Creating filesystem with 524288 4k blocks and 131072 inodes
Filesystem UUID: 3c630bd2-920a-4ef1-88e5-e5d73e55722e
Superblock backups stored on blocks:
	32768, 98304, 163840, 229376, 294912

Allocating group tables: done 
Writing inode tables: done 
Creating journal (16384 blocks): done
Writing superblocks and filesystem accounting information: done 

.WARN[2018-03-01T02:36:16.016242014Z] [!] DON'T BIND ON ANY IP ADDRESS WITHOUT setting --tlsverify IF YOU DON'T KNOW WHAT YOU'RE DOING [!]
WARN[2018-03-01T02:36:16.046013445Z] could not change group /var/run/docker.sock to docker: error parsing groups for docker: open /etc/group: no such file or directory
INFO[2018-03-01T02:36:16.132001246Z] libcontainerd: new containerd process, pid: 385
WARN[0000] containerd: low RLIMIT_NOFILE changing to max  current=1024 max=4096
WARN[2018-03-01T02:36:17.376770196Z] failed to rename /var/lib/docker/tmp for background deletion: rename /var/lib/docker/tmp /var/lib/docker/tmp-old: no such file or directory. Deleting synchronously
INFO[2018-03-01T02:36:18.105367207Z] Graph migration to content-addressability took 0.00 seconds
WARN[2018-03-01T02:36:18.116757993Z] Your kernel does not support cgroup cfs period
WARN[2018-03-01T02:36:18.121435121Z] Your kernel does not support cgroup cfs quotas
WARN[2018-03-01T02:36:18.126473998Z] Your kernel does not support cgroup rt period
WARN[2018-03-01T02:36:18.131458666Z] Your kernel does not support cgroup rt runtime
INFO[2018-03-01T02:36:18.145690230Z] Loading containers: start.
INFO[2018-03-01T02:36:21.813559120Z] Default bridge (docker0) is assigned with an IP address 172.17.0.0/16. Daemon option --bip can be used to set a preferred IP address
INFO[2018-03-01T02:36:24.723837997Z] Loading containers: done.
WARN[2018-03-01T02:36:24.773793675Z] Could not get operating system name: Error opening /usr/lib/os-release: open /usr/lib/os-release: no such file or directory
WARN[2018-03-01T02:36:25.698107698Z] failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc4+dev
spec: 1.0.0

INFO[2018-03-01T02:36:25.751956121Z] Docker daemon                                 commit=afdb6d44a80f777069885a9ee0e0f86cf841b1bb graphdriver(s)=overlay2 version=17.09.0-ce
INFO[2018-03-01T02:36:25.769218990Z] Daemon has completed initialization
INFO[2018-03-01T02:36:26.005833826Z] API listen on /var/run/docker.sock
INFO[2018-03-01T02:36:26.017994548Z] API listen on 127.0.0.1:5555
CONTAINER ID        IMAGE               COMMAND             CREATED             STATUS              PORTS               NAMES
WARN[2018-03-01T02:36:26.519507013Z] Could not get operating system name: Error opening /usr/lib/os-release: open /usr/lib/os-release: no such file or directory
WARN[2018-03-01T02:36:26.625055735Z] failed to retrieve docker-runc version: unknown output format: runc version 1.0.0-rc4+dev
spec: 1.0.0

v2.2.0-kubernetes-0.5.0: Pulling from kubespark/spark-driver

6f41530e: Pulling fs layer
6e766a1b: Pulling fs layer
68184682: Pulling fs layer
1fb4a3cd: Pulling fs layer
e45e255c: Pulling fs layer
337de485: Pulling fs layer
a7720947: Pulling fs layer
a08910ae: Pulling fs layer
fd7eda29: Pulling fs layer


Digest: sha256:7539c28c4dbfc55addf5c3f439d26b964c4b04cd780a066c708242867356eb0b
Status: Downloaded newer image for kubespark/spark-driver:v2.2.0-kubernetes-0.5.0
[  368.963566] reboot: Power down
output path ‘/nix/store/p9cqf1v7y7m6lyn1q1fjc60cmj2kdhkp-docker-image-kubespark-spark-driver-v2.2.0-kubernetes-0.5.0.tar’ has sha256 hash ‘0krb538sxyq9wr12glkm9z0w3pbiplx4g5hx9h5z9h3pmi6qqq89’ when ‘02zbarrqchl2f1n0c2kqrl24nk4ndg93kx63ypfmmidz9n6c4fbm’ was expected
error: build of '/nix/store/c5fm21bm6clm88cwysm38ilhb0nkw1v9-docker-image-kubespark-spark-driver-v2.2.0-kubernetes-0.5.0.tar.drv' on 'ssh://nix-docker' failed: output path ‘/nix/store/p9cqf1v7y7m6lyn1q1fjc60cmj2kdhkp-docker-image-kubespark-spark-driver-v2.2.0-kubernetes-0.5.0.tar’ has sha256 hash ‘0krb538sxyq9wr12glkm9z0w3pbiplx4g5hx9h5z9h3pmi6qqq89’ when ‘02zbarrqchl2f1n0c2kqrl24nk4ndg93kx63ypfmmidz9n6c4fbm’ was expected
cannot build derivation '/nix/store/wlwd1vf996j9lsb6j42qyz1cjvs59n87-docker-image-foo.tar.gz.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wlwd1vf996j9lsb6j42qyz1cjvs59n87-docker-image-foo.tar.gz.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36151
