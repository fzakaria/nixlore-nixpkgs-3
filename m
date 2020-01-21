From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-update: 1.5.2 -> 2.5.0
Date: Tue, 21 Jan 2020 00:25:18 +0000
Message-ID: <77377.rc368765992@nixpkgs.nixlore.dev>
In-Reply-To: <77377.patch.1bd8b17959ae@nixpkgs.nixlore.dev>
References: <77377@nixpkgs.nixlore.dev> <77377.patch.1bd8b17959ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77377#discussion_r368765992
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-update/default.nix b/pkgs/tools/package-management/cargo-update/default.nix
> @@ -1,29 +1,37 @@
> [...]
> -      };
> -    };
> +  meta = with stdenv.lib; {
> +    description = "A cargo subcommand for checking and applying updates to installed executables";
> +    homepage = "https://github.com/nabijaczleweli/cargo-update";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ gerschtli filalex77 ];
> +    platforms = platforms.all;

buildRustPackage already sets `platforms`
```suggestion
```
