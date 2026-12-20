From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dprint-plugins: update plugins and build from source
Date: Sun, 20 Dec 2026 13:48:01 +0000
Message-ID: <604954.rc4993242008@nixpkgs.nixlore.dev>
In-Reply-To: <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
References: <604954@nixpkgs.nixlore.dev> <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604954#discussion_r4993242008
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134801.D_evaMJ0W7fbdD3mQMibdw5XAB2Y66FwxS8VHUwLgz4@z>

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -18,58 +43,118 @@ let
> [...]
> +
> +        nativeBuildInputs = [ lld ];
> +
> +        meta = {
> +          description = data.description;
> +          license = lib.licenses.mit;
> +          maintainers = [ lib.maintainers.phanirithvij ];
> +        };

Would be nice to include the homepage here too.

```suggestion
        meta = {
          description = data.description;
          homepage = "https://github.com/${data.owner}/${data.repo}";
          license = lib.licenses.mit;
          maintainers = [ lib.maintainers.phanirithvij ];
        };
```
