From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Mon, 27 Apr 2020 02:41:12 +0000
Message-ID: <85930.rc415471576@nixpkgs.nixlore.dev>
In-Reply-To: <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r415471576
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/default.nix b/pkgs/development/dotnet-modules/python-language-server/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    # This makes it easier to experiment with the main build.
> +    nugetSource = stdenv.mkDerivation {
> +      pname = "python-language-server-nuget-deps";
> +      version = version;
> +
> +      unpackPhase = "true";
> +
> +      buildInputs = [Nuget];

```suggestion
      inherit version;

      dontUnpack = true;

      nativeBuildInputs = [ Nuget ];
```
