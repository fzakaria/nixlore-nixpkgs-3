From: "maxkrieger" <maxkrieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anki 2.1.15: pkg_resources missing
Date: Thu, 12 Sep 2019 20:17:57 +0000
Message-ID: <68601.c530988884@nixpkgs.nixlore.dev>
In-Reply-To: <68601@nixpkgs.nixlore.dev>
References: <68601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68601#issuecomment-530988884
X-GitHub-Login: maxkrieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intermediate fix: I put this in my `packageOverrides` in `~/.config/nixpkgs/config.nix`:
```
anki = pkgs.anki.overrideAttrs (oldAttrs: {
      propagatedBuildInputs = with python37Packages; [setuptools] ++ oldAttrs.propagatedBuildInputs;
    });
```
