From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Sun, 17 May 2020 16:14:57 +0000
Message-ID: <87914.rc426278234@nixpkgs.nixlore.dev>
In-Reply-To: <87914.patch.24227ad1a93c@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev> <87914.patch.24227ad1a93c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#discussion_r426278234
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +mkDerivation {
> +  pname = "jamulus";
> +  version = "3.5.3";
> +  src = fetchFromGitHub {
> +    owner = "corrados";
> +    repo = "jamulus";
> +    rev = "r3_5_3";

```suggestion
    rev = "r${stdenv.lib.replaceStrings [ "." ] [ "_" ] version}";
```

also you will need `mkDerivation rec {`
