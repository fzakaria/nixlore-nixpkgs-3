From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: take buildInputs
Date: Wed, 22 Aug 2018 12:23:20 +0000
Message-ID: <45435.rc211933315@nixpkgs.nixlore.dev>
In-Reply-To: <45435.patch.938b575a3be7@nixpkgs.nixlore.dev>
References: <45435@nixpkgs.nixlore.dev> <45435.patch.938b575a3be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45435#discussion_r211933315
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
> @@ -25,6 +25,7 @@
>  , preferLocalBuild ? false
>  , allowSubstitutes ? false
>  , meta ? {}
> +, buildInputs ? [ makeWrapper ]

`makeWrapper` should be passed as a `nativeBuildInput` for cross-compiling
