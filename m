From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] github-desktop: add GitHub Desktop to NixOS
Date: Fri, 18 Jan 2019 12:31:48 +0000
Message-ID: <53637.rc249026888@nixpkgs.nixlore.dev>
In-Reply-To: <53637.rc245953381@nixpkgs.nixlore.dev>
References: <53637@nixpkgs.nixlore.dev> <53637.rc245953381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53637#discussion_r249026888
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +    mv $out/usr/share $out/share
> +    mv $out/opt/GitHub\ Desktop $out/libexec
> +    rmdir $out/usr $out/opt
> +
> +    chmod -R g-w $out
> +
> +    # patch the binaries

Moving to `autopatchelfHook`made a substantial difference to the cleanliness/maintainability of the expression. It's currently failing atm in the patching phase. Have pushed code for the night and intend to pick this up again soon.
