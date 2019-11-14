From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Thu, 14 Nov 2019 05:30:16 +0000
Message-ID: <63720.c553731345@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-553731345
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone tried building with SSH enabled out of the box? I'm getting a `Missing privilege separation directory: /var/empty` on startup, even though SSH starts fine after logging in.

```
[diamond@nixos:/etc/nixos]$ systemctl --user status nixos-activation.service
● nixos-activation.service - Run user-specific NixOS activation
   Loaded: loaded (/nix/store/jfkpsxaidqm74y4708iydiqbgycxahd1-unit-nixos-activation.service/nixos-activation.service; static; vendor preset: enabled)
   Active: inactive (dead)
```

Edit1: It seems like this is very much just a one-timer after flashing the image. You can manually create this directory and it would just work.

Question: How do I add commands to run after image creation?
