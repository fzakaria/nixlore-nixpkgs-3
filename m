From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 28 Aug 2019 22:36:27 +0000
Message-ID: <67617.rc318820982@nixpkgs.nixlore.dev>
In-Reply-To: <67617.patch.b047ec51734c@nixpkgs.nixlore.dev>
References: <67617@nixpkgs.nixlore.dev> <67617.patch.b047ec51734c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67617#discussion_r318820982
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "5dbee5dc5ee06a07316ae5ebaf21ffa1970094dbae5985ad735e2807ef112644";
> +  };
> +  
> +  nativeBuildInputs = [ wrapQtAppsHook ];
> +  dontWrapQtApps = true;
> +
> +  disabled = !(python3Packages.pythonAtLeast "3.3");
> +  propagatedBuildInputs = with python3Packages ; [ pillow pyqt5 psutil python-slugify raven ];

Formatting it one per line will make the future diffs cleaner.

```suggestion
  propagatedBuildInputs = with python3Packages ; [
    pillow
    pyqt5
    psutil
    python-slugify
    raven
  ];
```
