From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix haskellPackages.dhall_1_28_0 and spago
Date: Thu, 19 Dec 2019 09:17:15 +0000
Message-ID: <75931.rc359756554@nixpkgs.nixlore.dev>
In-Reply-To: <75931@nixpkgs.nixlore.dev>
References: <75931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75931#discussion_r359756554
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/purescript/spago/spago-0.12.1-dhall-1.28.0.patch b/pkgs/development/tools/purescript/spago/spago-0.12.1-dhall-1.28.0.patch
> @@ -0,0 +1,122 @@
> +--- a/src/Spago/Config.hs

If possible, we generally don't like to carry around patches in the nixpkgs repo, but instead fetch them from upstream.

Could you pull this patch directly from upstream and apply it using `fetchPatch`.  If you grep through `pkgs/development/haskell-modules/configuration-common.nix` you should be able to find examples of people pulling in patches from GitHub PRs.
