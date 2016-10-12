From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Wed, 12 Oct 2016 08:04:47 +0000
Message-ID: <16286.rc82954113@nixpkgs.nixlore.dev>
In-Reply-To: <16286.patch.213dc2144357@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev> <16286.patch.213dc2144357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#discussion_r82954113
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/20.nix b/pkgs/tools/security/gnupg/20.nix
> @@ -3,13 +3,13 @@
>  
>  # Each of the dependencies below are optional.
>  # Gnupg can be built without them at the cost of reduced functionality.
> -, pinentry ? null, x11Support ? true
> +, pinentry ? null, guiSupport ? true

I'm for this in theory, but against this in practice. The name `x11Support` is currently pretty much the standard in nixpkgs (with < 10 exceptions).
