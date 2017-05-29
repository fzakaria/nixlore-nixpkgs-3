From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Mon, 29 May 2017 11:55:50 +0000
Message-ID: <25980.rc118921657@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r118921657
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/basic.nix b/pkgs/development/ruby-modules/bundler-env/basic.nix
> @@ -0,0 +1,140 @@
> [...]
> +    copyIfBundledByPath mainGem;
> +
> +  # We have to normalize the Gemfile.lock, otherwise bundler tries to be
> +  # helpful by doing so at run time, causing executables to immediately bail
> +  # out. Yes, I'm serious.
> +  confFiles = runCommand "gemfile-and-lockfile" {} ''
> +    mkdir -p $out
> +    ${maybeCopyAll pname}

that would mean that the dependencies would be re-built is any of the project files are changing right?
