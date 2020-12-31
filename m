From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 02:15:18 +0000
Message-ID: <85827.rc550377617@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc550364329@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc550364329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550377617
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,150 @@
> [...]
> +    # };
> +
> +    # src = stdenv.lib.sourceByRegex (fetchFromGitHub {
> +    #   owner = "oilshell";
> +    #   repo = "oil";
> +    #   rev = "ea80cdad7ae1152a25bd2a30b87fe3c2ad32394a";
> +    #   sha256 = "0pxn0f8qbdman4gppx93zwml7s5byqfw560n079v68qjgzh2brq2";
> +    # }) [".*"];

```
/*
      This feels a little dumb; I assume it's wrongish. I was hoping
      to be able to filter the source down to knock out parts of the
      source that I'm not using, but I get errors just trying to get
      *anything* working with the approaches commented out below.

      On IRC eadwu[m] suggested dropping them in extraPostFetch.

      It's not critical to drop most of these; the primary target is
      the vendored fork of Python-2.7.13, which is ~ 55M and over 3200
      files, dozens of which get interpreter script patches in fixup.
      */
```
