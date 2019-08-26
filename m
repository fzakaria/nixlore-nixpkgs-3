From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Mon, 26 Aug 2019 14:04:16 +0000
Message-ID: <67392.rc317618907@nixpkgs.nixlore.dev>
In-Reply-To: <67392.rc317606576@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev> <67392.rc317606576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#discussion_r317618907
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -63,6 +63,9 @@ rec {
>          # Pointless to do this on a remote machine.
>          preferLocalBuild = true;
>          allowSubstitutes = false;
> +        meta = {
> +          binPath = destination;

quick review suggests those are used only for build process, so probably not a subject for this PR
