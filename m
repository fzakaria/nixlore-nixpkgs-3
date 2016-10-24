From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Mon, 24 Oct 2016 23:09:58 +0000
Message-ID: <19759.rc84802804@nixpkgs.nixlore.dev>
In-Reply-To: <19759.rc84559259@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev> <19759.rc84559259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759#discussion_r84802804
X-GitHub-Login: nand0p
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

in a dev/test environment, bb master and worker may run on same machine. This is probably a common setup.

Unlikely in production, although i can imagine a scenario where a dedicated builder/worker would need to run on master (to make use of instance profile, secrets, etc), but that would be an edge case, and there are probably better ways to set worker environment.
