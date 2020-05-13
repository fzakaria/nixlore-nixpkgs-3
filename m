From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: add avxSupport option
Date: Wed, 13 May 2020 10:48:25 +0000
Message-ID: <87546.rc424345356@nixpkgs.nixlore.dev>
In-Reply-To: <87546.patch.20235a89f8f2@nixpkgs.nixlore.dev>
References: <87546@nixpkgs.nixlore.dev> <87546.patch.20235a89f8f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87546#discussion_r424345356
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/j/default.nix b/pkgs/development/interpreters/j/default.nix
> @@ -1,4 +1,6 @@
> -{ stdenv, fetchFromGitHub, readline, libedit, bc }:
> +{ stdenv, fetchFromGitHub, readline, libedit, bc
> +, avxSupport ? true

Not all builders might support avx, does compilation fails if that was the case? Does the binary run on machines without avx?
