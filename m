From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bazarr
Date: Sun, 10 May 2020 17:04:20 +0000
Message-ID: <87495.rc422671676@nixpkgs.nixlore.dev>
In-Reply-To: <87495.rc422671137@nixpkgs.nixlore.dev>
References: <87495@nixpkgs.nixlore.dev> <87495.rc422671137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87495#discussion_r422671676
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -0,0 +1,80 @@
> [...]
> +        default = "bazarr";
> +        description = "Group under which bazarr runs.";
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.tmpfiles.rules = [

Well, using `StateDirectory` means the whole `dataDir` option should be removed, because `StateDirectory` can only be a name and not a full path: the final state directory becomes `/var/lib/${StateDirectory}`.
