From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update: meguca, quicktemplate, statik, hydron -> Convert to buildGoModule
Date: Thu, 29 Aug 2019 03:42:12 +0000
Message-ID: <67666.rc318874768@nixpkgs.nixlore.dev>
In-Reply-To: <67666.rc318871000@nixpkgs.nixlore.dev>
References: <67666@nixpkgs.nixlore.dev> <67666.rc318871000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67666#discussion_r318874768
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -28,68 +28,122 @@ in with lib; {
> [...]
>      };
>  
> -    assumeReverseProxy = mkOption {
> +    reverseProxy = mkOption {
>        type = types.bool;
>        default = false;
> -      description = "Assume the server is behind a reverse proxy, when resolving client IPs.";
> +

To match the config file, if you scroll to the line 240, you should see that we have already migrated properly.
`(mkRenamedOptionModule [ "services" "meguca" "assumeReverseProxy" ] [ "services" "meguca" "reverseProxy" ])`
