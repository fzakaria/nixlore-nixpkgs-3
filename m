From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Wed, 28 Jun 2017 22:50:00 +0000
Message-ID: <25980.rc124676154@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.0641253ae66d@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.0641253ae66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r124676154
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/testing/tap-support.nix b/pkgs/development/ruby-modules/testing/tap-support.nix
> @@ -0,0 +1,21 @@
> +with builtins;
> +let
> +  withIndexes = list: genList (idx: (elemAt list idx) // {index = idx;}) (length list);
> +
> +  testLine = report: "${okStr report} ${toString (report.index + 1)} ${report.description}" + testDirective report + testYaml report;
> +
> +  # These are part of the TAP spec, not yet implemented.

Open an issue for this problem and reference the opened issue here.
