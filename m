From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: init at 3.5.0
Date: Mon, 13 Apr 2020 13:01:20 +0000
Message-ID: <67615.rc407466697@nixpkgs.nixlore.dev>
In-Reply-To: <67615.patch.b3d8ba1f01d6@nixpkgs.nixlore.dev>
References: <67615@nixpkgs.nixlore.dev> <67615.patch.b3d8ba1f01d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67615#discussion_r407466697
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomplate/default.nix b/pkgs/development/tools/gomplate/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  goPackagePath = "github.com/hairyhenderson/gomplate";
> +  subPackages = [ "cmd/gomplate" ];
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "A flexible commandline tool for template rendering. Supports lots of local and remote datasources";
> +    homepage = https://gomplate.ca/;

```suggestion
    homepage = "https://gomplate.ca/";
```

https://github.com/NixOS/rfcs/pull/45
