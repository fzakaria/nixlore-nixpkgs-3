From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Tue, 05 May 2026 17:35:15 +0000
Message-ID: <511134.rc3190384908@nixpkgs.nixlore.dev>
In-Reply-To: <511134.rc3190161218@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev> <511134.rc3190161218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#discussion_r3190384908
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260505173515.TIAbU9wiPaa77lqmQV8Zs548G_JEsXGalDd8AqUKg7k@z>

> diff --git a/pkgs/by-name/lu/lute/package.nix b/pkgs/by-name/lu/lute/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +
> +    # Luthier invokes git to fetch version
> +    gitMinimal

Sorry for the confusion, luthier invokes git to get *git's version*, not Lute's version 😂 It does this at startup (so it requires git to run successfully), but it only makes use of the version when it is asked to fetch dependencies to determine the flags to invoke git with (which it never does because we already fetched everything ourselves).
