From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredwg: init at 0.10.1
Date: Mon, 06 Jul 2020 20:48:07 +0000
Message-ID: <71864.rc450471604@nixpkgs.nixlore.dev>
In-Reply-To: <71864.patch.5b1ac2f626e9@nixpkgs.nixlore.dev>
References: <71864@nixpkgs.nixlore.dev> <71864.patch.5b1ac2f626e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71864#discussion_r450471604
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libredwg/default.nix b/pkgs/development/libraries/libredwg/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    make check
> +  '';
> +
> +  meta = with lib; {
> +    description = "LibreDWG - free implementation of the DWG file format";

No need to duplicate the project name here:

```suggestion
    description = "Free implementation of the DWG file format";
```
