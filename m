From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] accounts-sso updates
Date: Fri, 30 Nov 2018 18:21:55 +0000
Message-ID: <51263.rc237955328@nixpkgs.nixlore.dev>
In-Reply-To: <51263.rc237863786@nixpkgs.nixlore.dev>
References: <51263@nixpkgs.nixlore.dev> <51263.rc237863786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51263#discussion_r237955328
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsignon-glib/default.nix b/pkgs/development/libraries/libsignon-glib/default.nix
> @@ -2,17 +2,17 @@
> [...]
>  
> -  name = "${pname}-2018-10-24";
> +  name = "${pname}-${version}";
>  
>    outputs = [ "out" "dev" "devdoc" "py" ];
>  
>    src = fetchgit {
>      url = "https://gitlab.com/accounts-sso/${pname}";

They use a submodule for the Signon DBus specification that's shared across their projects. 
`fetchFromGitLab` won't get the submodule.
