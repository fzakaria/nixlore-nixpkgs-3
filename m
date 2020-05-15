From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/generic-builder.nix: Fix C lib multiple inclusions
Date: Fri, 15 May 2020 18:46:37 +0000
Message-ID: <87881.c629419627@nixpkgs.nixlore.dev>
In-Reply-To: <87881@nixpkgs.nixlore.dev>
References: <87881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87881#issuecomment-629419627
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Why does this only happen on OSX?

The code in question is not executed on any other platform! This is a hack to work around a length limitation of LD_LIBRARY_PATH on Darwin (or, well, it's DYNLIBPATH or whatever, but you know what I mean). Now I remember ... we introduced that hack when MacOS Sierra came out.

> * Why do we need to unprettify all package conf files?

I seem to recall that older versions of GHC could not parse the pretty-printed config files properly under certain circumstances, so all the newlines and indentation were removed to work around that issue. It's possible that current versions of GHC don't have that problem any more and that we can remove the un-pretty'fying stage.
