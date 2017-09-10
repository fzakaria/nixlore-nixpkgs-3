From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-software-3.24.3 fails to build
Date: Sun, 10 Sep 2017 03:50:07 +0000
Message-ID: <29157.c328317851@nixpkgs.nixlore.dev>
In-Reply-To: <29157@nixpkgs.nixlore.dev>
References: <29157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29157#issuecomment-328317851
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman a workaround for the time being:

```
environment.gnome3.excludePackages = [
    # gnome-software doesn't build and it wouldn't work with nixos anyway, at
    # least before something like this is done:
    # RFC: Generating AppStream Metadata #15932:
    # https://github.com/NixOS/nixpkgs/issues/15932
    pkgs.gnome3.gnome-software
  ];
```

Perhaps `gnome-software` should be excluded by default, unless someone is motivated to work on https://github.com/NixOS/nixpkgs/issues/15932

What do you think?

cc @jtojnar, @lheckemann, @ryantm, @romildo, @teh, @matthewbauer
