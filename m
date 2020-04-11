From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd ssh: cp: cannot stat '/etc/secrets/initrd/ssh_host_ed25519_key': No such file or directory
Date: Sat, 11 Apr 2020 07:52:11 +0000
Message-ID: <84976.c612359255@nixpkgs.nixlore.dev>
In-Reply-To: <84976@nixpkgs.nixlore.dev>
References: <84976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84976#issuecomment-612359255
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see an error in the code:
```
cp -Lr ${source'} "$out/secrets/${dest}"
```
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1.nix#L148

But even fixing it to:
```
cp -Lr "${source}" "$out/secrets/${dest}"
```
won't make the error go away.

Also the mismatch in the examples:
```
        "/etc/secrets/initrd/ssh_host_ed25519_key"
```
vs.
```
        <prompt># </prompt>ssh-keygen -t ed25519 -N "" -f /etc/secrets/initrd/ssh_host_ed_25519_key
```
didn't fix the problem.
