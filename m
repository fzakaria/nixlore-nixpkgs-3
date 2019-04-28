From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update echoip, switch to buildGoModule
Date: Sun, 28 Apr 2019 20:12:59 +0000
Message-ID: <60386.rc279210347@nixpkgs.nixlore.dev>
In-Reply-To: <60386.rc279209507@nixpkgs.nixlore.dev>
References: <60386@nixpkgs.nixlore.dev> <60386.rc279209507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60386#discussion_r279210347
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/echoip/default.nix b/pkgs/servers/echoip/default.nix
> @@ -1,21 +1,17 @@
> [...]
>    };
>  
> -  goDeps = ./deps.nix;
> -
> -  outputs = [ "bin" "out" ];
> +  modSha256 = "025p891klwpid5fw4z39fimgfkwgkcwqpn5276hflzdp1hfv35ly";
>  
>    postInstall = ''

What is the issue here?
The only reason there was `out` output defined(originally) was to put `index.html` there. This PR does not modify that behavior.
