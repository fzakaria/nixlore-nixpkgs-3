From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to download the oraclejdk package
Date: Sun, 23 Sep 2018 14:49:38 +0000
Message-ID: <47223.c423821974@nixpkgs.nixlore.dev>
In-Reply-To: <47223@nixpkgs.nixlore.dev>
References: <47223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47223#issuecomment-423821974
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see this section on installing unfree software and after setting the relevant settings, try installing it again. It should emit instructions that you can follow.

https://nixos.org/nixpkgs/manual/#chap-packageconfig

Particularly, system-wide:

```
# /etc/nixos/configuration.nix
{
  nixpkgs.config = {
    allowUnfree = true;
  };
}
```

Or user-wide:

```
# ~/.config/nixpkgs/config.nix
{
  allowUnfree = true;
}
```
