From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hypothesis: set CI only in check phases
Date: Fri, 18 Dec 2026 22:36:31 +0000
Message-ID: <604424.rc4984124991@nixpkgs.nixlore.dev>
In-Reply-To: <604424.patch.0a041d6cb0c1@nixpkgs.nixlore.dev>
References: <604424@nixpkgs.nixlore.dev> <604424.patch.0a041d6cb0c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604424#discussion_r4984124991
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/setup-hook.sh b/pkgs/development/python-modules/hypothesis/setup-hook.sh
> @@ -2,4 +2,5 @@ hypothesisActivateProfileForCI() {
>      export CI=1
>  }
>  
> -postHooks+=(hypothesisActivateProfileForCI)
> +preCheckHooks+=(hypothesisActivateProfileForCI)
> +preInstallCheckHooks+=(hypothesisActivateProfileForCI)

I think one of these would be enough for normal Python packages. (probably the second ?)
