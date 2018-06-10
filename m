From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC/RDY] flent: add manpage + init http-getter
Date: Sun, 10 Jun 2018 21:26:47 +0000
Message-ID: <41614.rc194270985@nixpkgs.nixlore.dev>
In-Reply-To: <41614.patch.e96ce01e766a@nixpkgs.nixlore.dev>
References: <41614@nixpkgs.nixlore.dev> <41614.patch.e96ce01e766a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41614#discussion_r194270985
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flent/default.nix b/pkgs/applications/networking/flent/default.nix
> @@ -10,13 +39,25 @@ buildPythonApplication rec {
> [...]
>    propagatedBuildInputs = [
>      matplotlib
>      procps
>      pyqt5
>    ];
>  
> +  postBuild = stdenv.lib.optionalString withMan ''
> +    make man

This `postBuild` is not necessary and can be removed. The manual is built automatically.
