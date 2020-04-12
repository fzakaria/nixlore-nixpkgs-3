From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pykms: fix/enhance logging
Date: Sun, 12 Apr 2020 10:45:31 +0000
Message-ID: <81366.rc407180229@nixpkgs.nixlore.dev>
In-Reply-To: <81366.patch.462fa8bbaf9c@nixpkgs.nixlore.dev>
References: <81366@nixpkgs.nixlore.dev> <81366.patch.462fa8bbaf9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81366#discussion_r407180229
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pykms/default.nix b/pkgs/tools/networking/pykms/default.nix
> @@ -29,6 +29,29 @@ let
>      fi
>    '');
>  
> +  loggingPatch =

We usually don't inline patches inside nix.

We prefer to fetch them from a PR to upstream, or if that's not feasible, ship them as a patchfile next to the `default.nix`.
