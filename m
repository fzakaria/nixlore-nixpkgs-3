From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release.nix: add patchShebangs test
Date: Sun, 16 Sep 2018 18:27:35 +0000
Message-ID: <46756.rc217923419@nixpkgs.nixlore.dev>
In-Reply-To: <46756.rc217922908@nixpkgs.nixlore.dev>
References: <46756@nixpkgs.nixlore.dev> <46756.rc217922908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46756#discussion_r217923419
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -77,6 +77,7 @@ let
>                jobs.tests.cc-wrapper-libcxx-39.x86_64-darwin
>                jobs.tests.stdenv-inputs.x86_64-darwin
>                jobs.tests.macOSSierraShared.x86_64-darwin
> +              jobs.tests.patch-shebangs.x86_64-darwin

We could use `[] ++ builtins.getAttrValues jobs.foo` everywhere instead. However the unstable jobset would update if there's an evaluation error for one of the platforms, instead of making the job disappear.
