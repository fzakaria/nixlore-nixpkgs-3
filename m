From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: wrapPython: only inject Python code, don't wrap with makeWrapper
Date: Sat, 23 Mar 2019 15:41:18 +0000
Message-ID: <58174.rc268398940@nixpkgs.nixlore.dev>
In-Reply-To: <58174.patch.3b6d447ffd04@nixpkgs.nixlore.dev>
References: <58174@nixpkgs.nixlore.dev> <58174.patch.3b6d447ffd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58174#discussion_r268398940
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
> @@ -29,14 +29,14 @@ makeSetupHook {
>          '';
>  
>          # This preamble does two things:
> -        # * Sets argv[0] to the original application's name; otherwise it would be .foo-wrapped.
> -        #   Python doesn't support `exec -a`.
> +        # * Adds all required binary directories to PATH

Append, prepend ?
