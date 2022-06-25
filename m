From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunar settings are not saved
Date: Sat, 25 Jun 2022 15:46:11 +0000
Message-ID: <65771.c1166313380@nixpkgs.nixlore.dev>
In-Reply-To: <65771@nixpkgs.nixlore.dev>
References: <65771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65771#issuecomment-1166313380
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It depends on a dbus service provided by `xfconf` and should be enabled in the configuration:

```[nix]
  services.dbus.packages = with pkgs; [
    xfce.xfconf
  ];
```

I do not think that it is possible to accomplish this without a module. Maybe we can add an option `programs.thunar.enable`.
