From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] powerd: init at 1.0.0
Date: Sat, 21 Dec 2019 19:19:42 +0000
Message-ID: <75706.rc360663901@nixpkgs.nixlore.dev>
In-Reply-To: <75706.rc359881895@nixpkgs.nixlore.dev>
References: <75706@nixpkgs.nixlore.dev> <75706.rc359881895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75706#discussion_r360663901
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/powerd.nix b/nixos/modules/services/hardware/powerd.nix
> @@ -0,0 +1,80 @@
> [...]
> +            --check-interval ${toString cfg.checkInterval} \
> +            --warn-on-level ${toString cfg.warnOnLevel} \
> +            --warn-message "${cfg.warnMessage}" \
> +            --exec-on-level ${toString cfg.execOnLevel} \
> +            --exec-command "${cfg.execCommand}"
> +      '';
> +      serviceConfig = {
> +        User = cfg.user;

@Infinisil Yes I know, but are they popular? I've never used any because of this issue #21460
