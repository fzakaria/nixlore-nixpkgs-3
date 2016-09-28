From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rewrite chroot-user.rb in C/C++
Date: Wed, 28 Sep 2016 18:19:05 +0000
Message-ID: <19047.c250253520@nixpkgs.nixlore.dev>
In-Reply-To: <19047@nixpkgs.nixlore.dev>
References: <19047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19047#issuecomment-250253520
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Oh, I should look at it! cc @lethalman in case he's interested in this thread.

@groxxda 

```
 nixpkgs git:(stable) ✗ nix-shell -A steam.env
steam-chrootenv:shlomo@abbradarbook:~/nixpkgs$ /run/current-system/sw/bin/mount --bind /tmp/tmp.17cvszFqco /tmp/tmp.1c7RygKNlH
mount: only root can use "--bind" option
steam-chrootenv:shlomo@abbradarbook:~/nixpkgs$ /run/current-system/sw/bin/mount -t sysfs none /tmp mount: only root can use "--types" option
```

I think that `mount(1)` checks if the user is root -- that's why this doesn't work. This means that we need to call `mount(2)` by ourselves...

@Mic92 (I was going to hit "Comment" but you were faster ~_^) I expect that LXC containers do user maps such that you have UID 0 in new userns -- we, however, need to retain user uid.
