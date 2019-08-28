From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakounePlugins: Add 5 kakoune plugins
Date: Wed, 28 Aug 2019 01:38:23 +0000
Message-ID: <67593.rc318360910@nixpkgs.nixlore.dev>
In-Reply-To: <67593.patch.16e0743e6087@nixpkgs.nixlore.dev>
References: <67593@nixpkgs.nixlore.dev> <67593.patch.16e0743e6087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67593#discussion_r318360910
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix b/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub }:

I think this should at least have `fzf` as an input and use `substitute` to set the default of `fzf_implementation` to the full path of the supplied `fzf`.  A cursory look at `fzf.kak` tells me the full path should work even though it's just documented as "fzf" or "skim".

A fancier method would be to have a `configure` option being an attribute set with an option (called `fzf-implementation`?), such that the user can select the default package, either `fzf` or `skim`.
