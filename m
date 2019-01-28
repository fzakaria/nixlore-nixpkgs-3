From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Git-Town Package
Date: Mon, 28 Jan 2019 09:08:22 +0000
Message-ID: <54732.rc251327317@nixpkgs.nixlore.dev>
In-Reply-To: <54732.patch.f80a30b6d047@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev> <54732.patch.f80a30b6d047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732#discussion_r251327317
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "Originate";
> +      repo = "git-town";
> +      rev = "v${version}";
> +      sha256 = "0hr0c6iya34lanfhsg9kj03l4ajalcfxkbn4bgwh0749smhi6mrj";
> +    };
> +
> +    buildFlagsArray = ''

buildFlagsArray should be a list of strings, not a string I guess
