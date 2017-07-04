From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Child Bash shells misbehave
Date: Tue, 04 Jul 2017 21:44:37 +0000
Message-ID: <27126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27126
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I am running `nix-shell`, it seems like any bash process except the top-level process will not have the `bind` builtin, will have a messed up prompt, and will not have an up arrow key that functions properly.

I'd like to know what makes the top-level bash process special.  Does it have a special environment variable or command-line argument passed to it to make it behave better?

I would also suggest fixing this so that child Bash processes are more like the top-level one.

### Steps to reproduce

I am running Nix on Arch Linux (not NixOS).  If I clone this repository, check out commit 7d36ae33df, change into the top-level directory, and run `nix-shell --pure -A hello` then a nice Bash session starts up.  The Bash prompt looks good, and the `bind` builtin is supported.  But if I run `bash` inside that shell to start a child shell, I get a shell that is a lot worse.  The prompt reverts back to the default prompt that I specify in `~/.bashrc` of the Arch Linux system (except with extra slashes added), and `type bind` returns an error, and the up arrow key stops working properly (types `^[[A` instead of going through the command history).  I can also demonstrate the issue quickly by just running `bash -c "type bind"`.  Here is a shell session showing the issue:

```
$ nix-shell --pure -A hello

[nix-shell:~/nixpkgs]$ type bind
bind is a shell builtin

[nix-shell:~/nixpkgs]$ bash
\[\]\[\]david@davidvm5 \[\]~/nixpkgs\[\]
$ type bind
bash: type: bind: not found
\[\]\[\]david@davidvm5 \[\]~/nixpkgs\[\]
```


## Technical details

* System: Arch Linux x86_64, relatively up-to-date
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: 17.09pre110215.7d36ae33df
* Sandboxing enabled: no (`/etc/nix/nix.conf` does not exist)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27126
