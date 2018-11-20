From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Tue, 20 Nov 2018 18:16:31 +0000
Message-ID: <50218.rc235115016@nixpkgs.nixlore.dev>
In-Reply-To: <50218.rc234571015@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev> <50218.rc234571015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#discussion_r235115016
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -0,0 +1,176 @@
> [...]
> +
> +      # Find git repositories and remove the `.git` directory entirely; Bazel
> +      # appears to work just fine, and this is a major source of
> +      # nondeterminism.
> +      find "$outputBase/external" -name '.git' -type d -exec rm -rf {} '+'
> +
> +      # Convert symbolic links to relative ones
> +      ( cd "$outputBase/external" && symlinks -cr . )

You are right, the first two lines were missing in my output. Strange. When I open the version from master it seems fixed.
