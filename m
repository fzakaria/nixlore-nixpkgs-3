From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Fri, 28 Oct 2016 21:46:05 +0000
Message-ID: <16286.rc85615711@nixpkgs.nixlore.dev>
In-Reply-To: <16286.rc82954113@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev> <16286.rc82954113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#discussion_r85615711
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

@veprbl This all used to make sense before gnupg switched to their brand new model centered around gpg-agent. You are right in that, as far as I can tell, nowadays it is hard to run gnupg without pinentry (although not impossible, there is an option to gpg-agent called `allow-loopback-pinentry`, and while I’m not sure how exactly it works, it seems that it instructs gpg to ask for the password on the terminal).

I still think that this `guiSupport` option might be useful as a quick shortcut, it’s just that instead of disabling pinentry completely it should adjust the flags of the default pinentry accordingly. But anyway, this is an issue separate from this one.
