From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create top-level fonts namespace
Date: Fri, 14 Oct 2016 18:08:55 +0000
Message-ID: <18928.c253878520@nixpkgs.nixlore.dev>
In-Reply-To: <18928@nixpkgs.nixlore.dev>
References: <18928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18928#issuecomment-253878520
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, it would be nice to have some closure of this. I would propose choosing one of the following three options:
1. No change. That is, this PR is closed and we keep the font package and attribute names as-is.
   
   This does not stop, for example, a future change of the attribute name `dejavu_fonts` to `dejavu-fonts` but it would be done on a case-by-case basis.
2. Continue with this PR and move font packages to their own attribute set `fonts`. To avoid the Ghostscript situation I would suggest that this move only apply to "pure" font packages, that is, the ones present in `pkgs/data/fonts`. Further this change includes the clean up of attribute and package names as discussed above.
   
   As noted, with this option we have to accept that users must install fonts through an attribute name that may be unintuitive.
3. Close this PR but perform a font attribute and package name cleanup similar to the one discussed above. That is, fonts are still present in `all-packages.nix` but their attribute and package names are cleaned up and modernized. For example `anonymousPro` and `dejavu_fonts` are renamed to `anonymous-pro` and `dejavu-fonts`. Further, we agree that in the case where a name conflict occurs between a font and software package the software package "wins" and the font attribute and package names will begin with `fonts-`.

Do these seem reasonable? Is there anything I have missed?
