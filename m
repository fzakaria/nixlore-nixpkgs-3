From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Fri, 21 Oct 2016 23:09:50 +0000
Message-ID: <19759.rc84559259@nixpkgs.nixlore.dev>
In-Reply-To: <19759@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759#discussion_r84559259
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/default.nix b/nixos/modules/services/continuous-integration/buildbot/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +      path = cfg.packages;
> +
> +      preStart = "${pkgs.buildbot-ui}/bin/buildbot create-master master";
> +
> +      script = "${pkgs.buildbot-ui}/bin/buildbot start master";
> +
> +      postStart = ''
> +        until [[ $(${pkgs.curl}/bin/curl -s --head -w '\n%{http_code}' http://localhost:${toString cfg.port} | tail -n1) =~ ^(200|403)$ ]]; do

what is that for?
