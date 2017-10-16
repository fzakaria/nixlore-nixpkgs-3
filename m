From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix munin_stats plugin when running munin-node only
Date: Mon, 16 Oct 2017 10:49:51 +0000
Message-ID: <30426.rc144813892@nixpkgs.nixlore.dev>
In-Reply-To: <30426.rc144719791@nixpkgs.nixlore.dev>
References: <30426@nixpkgs.nixlore.dev> <30426.rc144719791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30426#discussion_r144813892
X-GitHub-Login: florianjacob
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

I was totally not aware of those serviceConfig options, they look great, thank you! 😃

Problem here would be though that `/var/run/munin` is not only used as your usual pid file folder, but also the plugin state is redirected from the default location of `/var/lib/munin/plugin-state` to `/var/run/munin` via the MUNIN_PLUGSTATE variable – the latter causing the actual problem with munin_stats plugin. It might not be good to clear the plugin state on every restart of the service. But I don't know why that's actually done.

The dual use traces back to the first commit of the service, @domenkozar, do you still know your reasons why you set `MUNIN_PLUGSTATE` to `/var/run/munin`?
