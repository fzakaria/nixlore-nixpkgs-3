From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gtimelog: 0.9.1 -> unstable-2020-05-16
Date: Sat, 15 Aug 2020 15:30:39 +0000
Message-ID: <66332.rc471003350@nixpkgs.nixlore.dev>
In-Reply-To: <66332.patch.b2d0d5441931@nixpkgs.nixlore.dev>
References: <66332@nixpkgs.nixlore.dev> <66332.patch.b2d0d5441931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66332#discussion_r471003350
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gtimelog/default.nix b/pkgs/development/python-modules/gtimelog/default.nix
> @@ -1,43 +1,58 @@
> [...]
> +  version = "unstable-2020-05-16";
>  
> -  src = pkgs.fetchurl {
> -    url = "https://github.com/gtimelog/gtimelog/archive/${version}.tar.gz";
> -    sha256 = "0qk8fv8cszzqpdi3wl9vvkym1jil502ycn6sic4jrxckw5s9jsfj";
> +  src = fetchFromGitHub {
> +    owner = "gtimelog";
> +    repo = "gtimelog";

```suggestion
    owner = pname;
    repo = pname;
```
