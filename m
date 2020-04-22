From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onionshare: init at 2.2
Date: Wed, 22 Apr 2020 19:04:14 +0000
Message-ID: <85765.rc413244361@nixpkgs.nixlore.dev>
In-Reply-To: <85765.patch.ffb41f8cf9ca@nixpkgs.nixlore.dev>
References: <85765@nixpkgs.nixlore.dev> <85765.patch.ffb41f8cf9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85765#discussion_r413244361
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    ];
> +
> +    patches = [ ./fix-paths.patch ];
> +
> +    # replace @tor@, @obfs4@, @geoip@ w/ store paths.
> +    inherit tor obfs4;
> +    inherit (tor) geoip;
> +    postPatch = "substituteAllInPlace onionshare/common.py";

This should work as-is, but please test first... I've been known to make mistakes.

```suggestion
    patches = [
      (substituteAll {
        src = ./fix-paths.patch;
        inherit tor obfs4;
        inherit (tor) geoip;
      })
    ];
```
