From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Check syntax also at build time
Date: Wed, 27 Jun 2018 18:03:42 +0000
Message-ID: <35395.c400776643@nixpkgs.nixlore.dev>
In-Reply-To: <35395@nixpkgs.nixlore.dev>
References: <35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35395#issuecomment-400776643
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There could be a hook in switch-to-configuration that is runs in a mount namespace with the updated new `/etc` mounted but without any other sandbox. This hook then could run before any old service is stopped. The check would be something like (in pseudo-shell script):
```
$ unshare --mount 
$namespace> mount --rbind / /tmp/sandbox
$namespace> mount --bind /nix/store/rghlmlk27y5ym6jnz7kv9nvp5n6wbqli-etc/etc /tmp/sandbox/etc/static
$namespace> chroot /tmp/sandbox /nix/store/<hash>-config-check || rollback
```
I am not sure how to cover things like /etc/passwd in this case. Maybe those special cases are simple enough to be be copied over somehow.

If somebody wants to implement this, but need some help with Linux namespaces, I can share my knowledge about this.
