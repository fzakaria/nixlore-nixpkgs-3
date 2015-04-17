From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added afpfs-ng
Date: Fri, 17 Apr 2015 08:34:58 +0000
Message-ID: <7324.c93943617@nixpkgs.nixlore.dev>
In-Reply-To: <7324@nixpkgs.nixlore.dev>
References: <7324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7324#issuecomment-93943617
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the `mount_afp` program checks the PATH when looking for `afpfsd`. This is a problem for adhoc builds:

```
[root@hakase:/home/auntieneo/code/nixpkgs]# ./result/bin/mount_afp afp://auntieneo:ohLookItsMyPassword@192.168.0.7/Macintosh\ HD ./mnt
The afpfs daemon does not appear to be running for uid 0, let me start it for you
The afpfs daemon does not appear to be running for uid 0, let me start it for you
Trying to startup afpfsd: No such file or directory
```

I was able to get that working with:

```
  preFixup = ''
     wrapProgram "$out/bin/mount_afp" \
     --prefix PATH : "''${out}/bin"
  '';
```

Note I'm using root only because I couldn't get a setuid wrapper to work. IDK if wrapProgram interferes with suid wrappers... but it would be good to have both working at the same time.

Other than that, it looks good. Tested it with my mac.

EDIT: Do these fuse apps need setuid? I don't even know.
EDIT EDIT: Never mind. I got setuid and mount_afp working 100%. My problem was somewhere unrelated.
