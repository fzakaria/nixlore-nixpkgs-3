From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix FreeCAD build 19.03
Date: Sun, 24 Mar 2019 16:36:27 +0000
Message-ID: <57879.rc268441840@nixpkgs.nixlore.dev>
In-Reply-To: <57879.rc268359033@nixpkgs.nixlore.dev>
References: <57879@nixpkgs.nixlore.dev> <57879.rc268359033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57879#discussion_r268441840
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
> @@ -16,8 +16,12 @@ buildPythonPackage rec {
>      sha256 = "18n14ha2d3j3ghg2f2aqnf2mks94nn7ma9ii7vkiwcay93zm82cf";
>    };
>  
> +  nativeBuildInputs = with pkgs; [
> +    swig1 coin3d soqt

Well, they were there, until b4acd9772975d549f491d48debb679cf4ec78133 specifically set `strictDeps` to true, but states that compile/runtime deps belong to `buildInputs`.  These two things seem to be opposed to each other, though, since this has the effect of `CFLAGS` not 
including the `buildInputs` dependencies anymore.  Equally probable that I misunderstood the whole thing, though.

TLDR: no idea, really.

Note that there is another WIP PR (see description) which deals with bringing pivy and everything else up-to-date.
