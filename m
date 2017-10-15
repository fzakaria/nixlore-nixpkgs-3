From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix munin_stats plugin when running munin-node only
Date: Sun, 15 Oct 2017 13:30:58 +0000
Message-ID: <30426.rc144719791@nixpkgs.nixlore.dev>
In-Reply-To: <30426.patch.086c0e60d117@nixpkgs.nixlore.dev>
References: <30426@nixpkgs.nixlore.dev> <30426.patch.086c0e60d117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30426#discussion_r144719791
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
> @@ -193,6 +193,9 @@ in
>        };
>      };
>  
> +    # munin_stats plugin breaks as of 2.0.33 when this doesn't exist
> +    systemd.tmpfiles.rules = [ "d /var/run/munin 0755 munin munin -" ];

Perhaps "serviceConfig.RuntimeDirectory=munin" is more appropriate here?
