From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stretchly: init at 0.19.1
Date: Tue, 16 Apr 2019 23:57:49 +0000
Message-ID: <59383.rc276035725@nixpkgs.nixlore.dev>
In-Reply-To: <59383.rc275938048@nixpkgs.nixlore.dev>
References: <59383@nixpkgs.nixlore.dev> <59383.rc275938048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59383#discussion_r276035725
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stretchly/default.nix b/pkgs/applications/misc/stretchly/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      $out/lib/stretchly/stretchly
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "break time reminder app";
> +    longDescription = ''
> +      stretchly is a cross-platform electron app that reminds you to take

@timokau Thanks for the review.

I've changed `description` to start with an upper-case letter in commit 1c39349ee7a.

I believe the first word in `longDescription` should remain lower-case, since it is the specific name of the software.  If you go to the github repo for `stretchly`, it appears that it is always used lower-case:

https://github.com/hovancik/stretchly

That is to say, the name of the software is stretchly, not Stretchly.

(This is similar to the following sentence: "`mv` is a Linux command."  In this sentence, you wouldn't capitalize `mv` because it is the name of a command.  The same argument follows for the use of `stretchly` in the `meta.longDescription` above.)
