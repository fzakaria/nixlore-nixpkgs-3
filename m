From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build` fails as user because of fail in tempdir()
Date: Thu, 02 Nov 2017 18:29:42 +0000
Message-ID: <29234.c341516752@nixpkgs.nixlore.dev>
In-Reply-To: <29234@nixpkgs.nixlore.dev>
References: <29234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29234#issuecomment-341516752
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot about `enable-linger`. This fixes the issue with mosh. I have no idea what happens in @matthiasbeyer case. I have the following mounts:

```console.
$ mount | grep run
tmpfs on /run type tmpfs (rw,nosuid,nodev,size=4047128k,mode=755)
ramfs on /run/keys type ramfs (rw,nosuid,nodev,relatime,mode=750)
tmpfs on /run/wrappers type tmpfs (rw,nodev,relatime)
tmpfs on /run/user/1000 type tmpfs (rw,nosuid,nodev,relatime,size=1618848k,mode=700,uid=1000,gid=100)
```
