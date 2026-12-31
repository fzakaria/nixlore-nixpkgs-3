From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.5.2 -> 2.8.0
Date: Thu, 31 Dec 2026 17:42:53 +0000
Message-ID: <604466.rc5111404708@nixpkgs.nixlore.dev>
In-Reply-To: <604466.patch.30bd9e3274df@nixpkgs.nixlore.dev>
References: <604466@nixpkgs.nixlore.dev> <604466.patch.30bd9e3274df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604466#discussion_r5111404708
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
> @@ -15,16 +15,16 @@ let
>      ;
>  in
>  
> -python3Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "nitrokey-app2";

The `pname` should match the upstream name, [which is `nitrokeyapp`](https://github.com/Nitrokey/nitrokey-app2/blob/0532742fb521c516f8a3e14cc2fcc8889fd3df71/pyproject.toml#L6), to make `pythonMetadataCheckHook` happy. 

See #608011 and #607440
