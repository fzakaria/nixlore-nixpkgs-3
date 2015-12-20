From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Sun, 20 Dec 2015 15:32:24 +0000
Message-ID: <11503.c166129480@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-166129480
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The automatically-generated packages are merged now, adding several thousand builds to Hydra. There are quite a few cases where builds are failing due to dependencies being too old; e.g., many of the `ac-*` packages want newer versions of `auto-complete`. There is a newer version available for most of these dependencies, but I intentionally allowed older, hand-written packages to override the newer, automatically-generated packages. 

The next step is to go through and remove the old expressions. If the old expressions made modifications to the packages (patches, etc.), then the generated expressions will need to be overridden. We can just override the parts of the generated expressions that need it; that way we still get new versions automatically. (I can help with that if it's not clear how to do it.) I think the responsibility for removing the old expressions should fall on their maintainers, so we need to track down all the maintainers and inform them. Controversial suggestion: old expressions that do not have a maintainer should just be removed in favor of the up-to-date expressions. Thoughts?
