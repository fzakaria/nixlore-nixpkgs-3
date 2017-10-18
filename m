From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltk: fix haskell-gi-overloading dependency
Date: Wed, 18 Oct 2017 06:33:27 +0000
Message-ID: <30462.rc145326048@nixpkgs.nixlore.dev>
In-Reply-To: <30462.rc145242525@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev> <30462.rc145242525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462#discussion_r145326048
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -978,4 +978,7 @@ self: super: {
>    # https://github.com/mgajda/json-autotype/issues/15
>    json-autotype = doJailbreak super.json-autotype;
>  
> +  # foo

This looks like a bug in the test suite. It's receiving a more elaborate install plan from Cabal than it expected, i.e. there are additional fields added into it. Maybe our version of Leksah doesn't work with Cabal 1.24.0.0? I'd ask upstream about this issue.
