From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Wed, 12 Apr 2017 19:41:49 +0000
Message-ID: <24844.c293685952@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-293685952
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very interesting.  I didn't know the loader can be so easily convinced to absolute path searches (without changing sonames).  It would really be a significant change to basic nix(pkgs) principles, maybe worth of an RFC before we switch (but I'd favor more investigation+testing before RFC).

`libGL`: we could patch that selectively &ndash; either converting it to non-absolute or removing the R(UN)PATH item completely.

~Looking at [the comment about DT_RUNPATH](https://github.com/NixOS/patchelf/compare/master...dezgeg:abs#diff-ecd3d9ea3a7bedb9da1146861deba89eR447), I wonder what would happen if two instances of the same library are attempted to be loaded into a single process (same sonames but different /nix/store paths).  For example, libGL may often have been linked against a different instance of libc...~  EDIT: now I see this part has been used all the time, if I understand it correctly.
