From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Matomo archive processing service
Date: Sun, 09 Dec 2018 13:47:30 +0000
Message-ID: <47747.rc240037567@nixpkgs.nixlore.dev>
In-Reply-To: <47747.rc239229851@nixpkgs.nixlore.dev>
References: <47747@nixpkgs.nixlore.dev> <47747.rc239229851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47747#discussion_r240037567
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -47,13 +51,27 @@ in {
> [...]
>            If you want to use another webserver than nginx, you need to set this to that server's user
>            and pass fastcgi requests to `index.php` and `piwik.php` to this socket.
>          '';
>        };
>  
> +      periodicArchiveProcessing = mkOption {
> +        type = types.bool;
> +        default = true;

I'd argue so, the only reason I can see to disable this is when a user wants to provide their own timer or use another method of execution instead of systemd timers.

The archive processing takes visits from the database and aggregates them to create plots and diagrams, it is non-destructive. If periodic archive processing is disabled, the same would happen when the user visits their matomo dashboard, just on demand instead of beforehand. On demand processing can even result in timeout, depending on the amount of data that has to be processed.

Even on low-end machines, e.g. Raspberry Pis, this makes sense, in order to make the dashboard more responsive and to split the work over time. With a Pi in mind though, I just added `CPUSchedulingPolicy = "idle"` and `IOSchedulingClass = "idle"` to reduce the responsiveness impact during the archive processing.
