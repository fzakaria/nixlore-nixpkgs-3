From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skypeforlinux asks for login details always after start
Date: Mon, 06 Apr 2020 14:28:15 +0000
Message-ID: <74343.c609829291@nixpkgs.nixlore.dev>
In-Reply-To: <74343@nixpkgs.nixlore.dev>
References: <74343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74343#issuecomment-609829291
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skype uses gnome keyring

1) enable gnome keyring in your configuration.nix:

   services.gnome3.gnome-keyring.enable = true;

2) either set up the right password in the gnome keyring yourselves
    (e.g. using seahorse gui)
    or easier

    - ensure that ~/.local/share/keyrings is empty

    - reboot

    - start skypeforlinux

    - login

    - quit

    - next time you start skypeforlinux, it will take your login details from the keyring
