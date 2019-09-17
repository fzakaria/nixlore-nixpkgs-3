From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ls4: init at 1.0
Date: Tue, 17 Sep 2019 22:16:44 +0000
Message-ID: <65619.rc325409691@nixpkgs.nixlore.dev>
In-Reply-To: <65619.rc316517171@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev> <65619.rc316517171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619#discussion_r325409691
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
> @@ -0,0 +1,38 @@
> +{ zlib, gcc, stdenv, fetchFromGitHub, overrideCC }:
> +
> +(overrideCC stdenv gcc).mkDerivation rec {

You could just use `gccStdenv` instead of `(overrideCC stdenv gcc)`, it should do the trick.
(note: I came here only via triage, and didn't actually review the whole PR)
