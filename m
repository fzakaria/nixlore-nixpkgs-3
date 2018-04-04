From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox-cli refuses to sync
Date: Wed, 04 Apr 2018 22:42:14 +0000
Message-ID: <35303.c378767894@nixpkgs.nixlore.dev>
In-Reply-To: <35303@nixpkgs.nixlore.dev>
References: <35303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35303#issuecomment-378767894
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the dropbox-cli-provided `dropbox` command downloads and installs a compiled binary to `~/.dropbox-dist/dropbox-lnx.x86_64-46.4.65`. I tried starting `dropbox` from there:

```
$ ~/.dropbox-dist/dropbox-lnx.x86_64-46.4.65/dropboxd       
/home/jdl/.dropbox-dist/dropbox-lnx.x86_64-46.4.65/dropboxd: line 14: /home/jdl/.dropbox-dist/dropbox-lnx.x86_64-46.4.65/dropbox: No such file or directory
```

Which is odd, because it does exist:
```
$ file ~/.dropbox-dist/dropbox-lnx.x86_64-46.4.65/dropbox  
/home/jdl/.dropbox-dist/dropbox-lnx.x86_64-46.4.65/dropbox: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.15, BuildID[sha1]=e30039ab0c2d6a77b64273f793a1c3b5f0f3646b, with debug_info, not stripped
```

Compare to some random nix-provided executable:
```
$ file `readlink $(which acpi)`
/nix/store/42nnn92gh1byzjh44ydihvw4dw1py39v-acpi-1.7/bin/acpi: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```

I thought it might be the `interpreter /lib64/ld-linux-x86-64.so.2` part, but

```
$ ldd ~/.dropbox-dist/dropbox-lnx.x86_64-46.4.65/dropbox
        linux-vdso.so.1 (0x00007ffe5bf22000)
        libpthread.so.0 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/libpthread.so.0 (0x00007f6ff2561000)
        libdl.so.2 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/libdl.so.2 (0x00007f6ff235d000)
        libutil.so.1 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/libutil.so.1 (0x00007f6ff215a000)
        libm.so.6 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/libm.so.6 (0x00007f6ff1e47000)
        libc.so.6 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib/libc.so.6 (0x00007f6ff1aa7000)
        /lib64/ld-linux-x86-64.so.2 => /nix/store/d54amiggq6bw23jw6mdsgamvs6v1g3bh-glibc-2.25-123/lib64/ld-linux-x86-64.so.2 (0x00007f6ff277f000)
```

seems to point to the right thing.

As a workaround, I'm currently running the dropbox CLI in a Docker container... feels bad :stuck_out_tongue:
