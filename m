From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faustlive: init at 2017-12-05
Date: Thu, 23 Aug 2018 19:13:29 +0000
Message-ID: <45493.rc212425672@nixpkgs.nixlore.dev>
In-Reply-To: <45493.patch.7ef0a74d1b80@nixpkgs.nixlore.dev>
References: <45493@nixpkgs.nixlore.dev> <45493.patch.7ef0a74d1b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45493#discussion_r212425672
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faustlive.nix b/pkgs/applications/audio/faust/faustlive.nix
> @@ -0,0 +1,48 @@
> [...]
> +, faust
> +, curl
> +, bc
> +, alsaLib
> +, gnused
> +, coreutils
> +, which 
> +}:

Wow. So much lines.

Try to organize them, putting various parameters in a same line (always respecting the magic 80-characters limit). 

Also, try to organize them by, what I would say?, logic. Libraries as (`libjack2`, `alsaLib`, `qt48Full`) grouped in a line, build tools (as `llvm` and `gnumake`) in other, auxiliary utilities (coreutils, with, gnused) in another one... You don't need to be overly accurate here, I think you get the general idea...
