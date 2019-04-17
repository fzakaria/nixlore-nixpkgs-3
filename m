From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ejabberd: refactor module, add test
Date: Wed, 17 Apr 2019 22:36:58 +0000
Message-ID: <59731.rc276459719@nixpkgs.nixlore.dev>
In-Reply-To: <59731.rc276444983@nixpkgs.nixlore.dev>
References: <59731@nixpkgs.nixlore.dev> <59731.rc276444983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59731#discussion_r276459719
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
> @@ -149,13 +138,18 @@ in {
> [...]
>            done
>          fi
>        '';
>      };
>  
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.logsDir} 0750 ${cfg.user} ${cfg.group} -"
> +      "d ${cfg.spoolDir} 0750 ${cfg.user} ${cfg.group} -"

Yes. Though I now notice you're missing the final parameter. Please add one more `-` to each entry.
