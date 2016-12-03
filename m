From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-container: support bridge and port forwarding for imperative nixos-container
Date: Sat, 03 Dec 2016 06:12:34 +0000
Message-ID: <20869.rc90751862@nixpkgs.nixlore.dev>
In-Reply-To: <20869.rc90751100@nixpkgs.nixlore.dev>
References: <20869@nixpkgs.nixlore.dev> <20869.rc90751100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20869#discussion_r90751862
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -318,6 +319,16 @@ let
>        '';
>      };
>  
> +    hostPort = mkOption {
> +      type = types.nullOr types.string;

First, now I found that `types.str` is the correct way, thanks for pointing this out.
The description is misleading. I will change it. 
I have to check whether `systemd-nspawn` can take multiple `--port` parameters. If so, it's much desirable to be a list. It would be better to be a list of key/values where key = protocol,hostPort,containerPort. Thanks for suggestion.
