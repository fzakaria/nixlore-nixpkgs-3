From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hypothesis: set CI only in check phases
Date: Sat, 19 Dec 2026 04:51:08 +0000
Message-ID: <604424.rc4986261345@nixpkgs.nixlore.dev>
In-Reply-To: <604424.rc4984124991@nixpkgs.nixlore.dev>
References: <604424@nixpkgs.nixlore.dev> <604424.rc4984124991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604424#discussion_r4986261345
X-GitHub-Login: benmccann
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

While `buildPythonPackage` remaps `checkPhase` to `installCheckPhase`, it doesn't remap the hooks. `pytestCheckHook` and `unittestCheckHook` still invoke `preCheck`, so I included both to cover all test runners.
