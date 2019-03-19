From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] limesurvey: 2.05_plus_141210 -> 3.17.1+190408, init module
Date: Tue, 19 Mar 2019 13:45:28 +0000
Message-ID: <57752.rc266892961@nixpkgs.nixlore.dev>
In-Reply-To: <57752.patch.5cf98d29e71a@nixpkgs.nixlore.dev>
References: <57752@nixpkgs.nixlore.dev> <57752.patch.5cf98d29e71a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57752#discussion_r266892961
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -0,0 +1,273 @@
> [...]
> +in
> +{
> +  # interface
> +
> +  options.services.limesurvey = {
> +    enable = mkEnableOption "Limesurvey web application.";
> +
> +    httpd = mkOption {

Possibly more fitting to call this to virtualHost instead of httpd?
