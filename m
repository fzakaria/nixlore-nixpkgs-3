From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Wed, 31 Dec 2025 00:17:09 +0000
Message-ID: <473285.rc2654345664@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r2654345664
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251231001709.ROM-zIDmd3jsPnx6qLtGd-VA5gYP3Mr-X8Sx-kP3iOc@z>

> diff --git a/pkgs/by-name/je/jelu/package.nix b/pkgs/by-name/je/jelu/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "jelu";
> +  version = "0.75.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/bayang/jelu/releases/download/v${version}/jelu-${version}.jar";
> +    hash = "sha256-dTd5dx8PWWfz/PGYheGabr3Lu7WxG/XDVW/huPHz7KY=";
> +  };

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "jelu";
  version = "0.75.2";

  src = fetchurl {
    url = "https://github.com/bayang/jelu/releases/download/v${finalAttrs.version}/jelu-${finalAttrs.version}.jar";
    hash = "sha256-dTd5dx8PWWfz/PGYheGabr3Lu7WxG/XDVW/huPHz7KY=";
  };
```
