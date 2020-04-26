From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Sun, 26 Apr 2020 14:41:08 +0000
Message-ID: <85026.rc415325878@nixpkgs.nixlore.dev>
In-Reply-To: <85026.rc415112672@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev> <85026.rc415112672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#discussion_r415325878
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -1,259 +1,300 @@
> [...]
> +
> +          outputs = [ "out" "dev" ];
> +
> +          passthru = {
> +            buildEnv = mkBuildEnv {} [];
> +            withExtensions = mkWithExtensions {} [];
> +            inherit (php-packages) packages extensions;
> +          };

Sounds good! I'll add it.
