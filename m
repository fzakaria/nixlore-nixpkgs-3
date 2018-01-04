From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] General ruby improvements for vagrant from source
Date: Thu, 04 Jan 2018 07:39:37 +0000
Message-ID: <33014.rc159593703@nixpkgs.nixlore.dev>
In-Reply-To: <33014.rc158602616@nixpkgs.nixlore.dev>
References: <33014@nixpkgs.nixlore.dev> <33014.rc158602616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33014#discussion_r159593703
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -41,7 +41,6 @@ lib.makeOverridable (
>  , patches ? []
>  , gemPath ? []
>  , dontStrip ? true
> -, remotes ? ["https://rubygems.org"]

The main reason I moved this under `source` is because `remotes` is only useful for some types of sources, e.g. `url` and `gem` but not `git`, and so I wanted to keep this nested under `source` like the other source-dependent attributes.

Also, I didn't see any places where this is used with a non-default value in Nixpkgs; I fixed the one instance where it was set. I don't think there's a large backwards-compatibility burdnen, as bundix always passes the `remotes` value under `source`, so only manual calls to `buildRubyGem` would be affected.
