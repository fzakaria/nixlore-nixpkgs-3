From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Fri, 28 Oct 2016 20:13:52 +0000
Message-ID: <16286.rc85602274@nixpkgs.nixlore.dev>
In-Reply-To: <16286.rc82954113@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev> <16286.rc82954113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#discussion_r85602274
X-GitHub-Login: kirelagin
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

@matthewbauer I can’t see how this is a problem. I believe, editing one’s config to rename one argument (after looking up the new name) is a fairly trivial operation. To make it even easier, we can update the derivation to check for the presence of the old flag and throw an error with the new name.
