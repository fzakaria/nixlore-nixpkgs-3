From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Thu, 07 Mar 2019 12:13:24 +0000
Message-ID: <56789.rc263356033@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262428599@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262428599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263356033
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
> @@ -272,11 +272,30 @@ in
>    ###### implementation
>    config = mkMerge [
>  
> -    (mkIf cfg.enable {
> +    (mkIf cfg.enable (let
> +      apiserverPaths = [

Looks good. Will have to test without easyCerts to see whether everything is still compatible.
