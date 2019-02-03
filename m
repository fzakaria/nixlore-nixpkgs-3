From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add bazel-remote as a go package and a nixos module
Date: Sun, 03 Feb 2019 17:07:51 +0000
Message-ID: <54996.rc253310426@nixpkgs.nixlore.dev>
In-Reply-To: <54996.patch.37558a2c5c2c@nixpkgs.nixlore.dev>
References: <54996@nixpkgs.nixlore.dev> <54996.patch.37558a2c5c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54996#discussion_r253310426
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazel-remote.nix b/nixos/modules/services/misc/bazel-remote.nix
> @@ -0,0 +1,146 @@
> [...]
> +        type = types.int;
> +        description = "The maximum size of the remote cache in GiB";
> +      };
> +
> +      htpasswdFile = mkOption {
> +        type = with types; nullOr path;
> +        default = null;
> +        description = "Path to a .htpasswd file. This flag is optional. Please read https://httpd.apache.org/docs/2.4/programs/htpasswd.html";

Use this to get links to render correctly: `<link xlink:href="https://example.com"/>`, and encase files in `<filepath>...</filepath>`. Also there's no need to point out that this setting is optional.
