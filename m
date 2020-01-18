From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termius: init at 5.10.1
Date: Sat, 18 Jan 2020 02:19:21 +0000
Message-ID: <76891.rc368199557@nixpkgs.nixlore.dev>
In-Reply-To: <76891.patch.93330aa8fe29@nixpkgs.nixlore.dev>
References: <76891@nixpkgs.nixlore.dev> <76891.patch.93330aa8fe29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76891#discussion_r368199557
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/termius/default.nix b/pkgs/applications/networking/termius/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "termius";
> +  version = "5.3.2";
> +
> +  src = fetchurl {
> +    url = "https://deb.termius.com/pool/main/t/termius-app/termius-app_5.3.2_amd64.deb";

```nix
"termius-app_5.3.2_amd64.deb"
```

->

```nix
"termius-app_${version}_amd64.deb"
```
