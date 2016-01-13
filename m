From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-env -i emacs" installs "emacs-2048-game-20151026.1433"
Date: Wed, 13 Jan 2016 14:01:09 +0000
Message-ID: <12353.c171298635@nixpkgs.nixlore.dev>
In-Reply-To: <12353@nixpkgs.nixlore.dev>
References: <12353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12353#issuecomment-171298635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if we add `__compare_version`, I still see we would have some problems in the way `nix-env -u` determines how to upgrade when there are multiple variants of a package, e.g. firefox and firefox-esr.

With this naming we correctly upgrade within the same variant (unless some rename has happened), but we can't express that if one installs either of these two, one wants (typically) to replace the other variant. (Otherwise there tend to be collisions, and the result typically won't be useful even after resolving them.)

Also, we can't express: firefox-wrapper is deprecated and should be upgraded to firefox. I think major packaging systems even can express this kind of things nowadays; we tend to focus on declarative specifications instead, but maybe we might improve those issues.

@peti, all of these issues seem easier to handle in the case that `nix-env` would store the **attribute path** that you specified during `nix-env -i` (instead of plain name). There would be at most one possibility to upgrade to or even downgrade (!) if the channel decided so, missing paths could be reported easily, and we already do provide aliases for deprecated attributes.
