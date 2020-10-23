From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Fri, 23 Oct 2020 12:25:12 +0000
Message-ID: <85842.rc510846721@nixpkgs.nixlore.dev>
In-Reply-To: <85842.rc430678532@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev> <85842.rc430678532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#discussion_r510846721
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/whitebophir.nix b/nixos/modules/services/web-apps/whitebophir.nix
> @@ -0,0 +1,54 @@
> [...]
> +        description = ''
> +          If enabled, start the online collaborative whiteboard server
> +          whitebophir. Persistent state will be maintained under
> +          <filename>/var/lib/whitebophir</filename>.
> +        '';
> +      };
> +
> +      package = mkOption {

I just thought about this again and wanted to remove this option, for the sake of simplicity. But it turns out that this option is important after all, especially in the current state where this pull request is not merged: While it is easy to import the whitebophir service from the local file syste, the default option `pkgs.whitebophir` won't work as long as this pull request is not merged.
