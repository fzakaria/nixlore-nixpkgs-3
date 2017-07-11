From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix html5lib error
Date: Tue, 11 Jul 2017 19:47:20 +0000
Message-ID: <27290.c314551659@nixpkgs.nixlore.dev>
In-Reply-To: <27290@nixpkgs.nixlore.dev>
References: <27290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27290#issuecomment-314551659
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running a full test of my use case (as described above) with the changes in this branch does work.

My guess is that when calibre uses html5lib directly, it depends on html5lib_0_9999999, while other code uses mechanize instead, which acts as a wrapper around the newer html5lib (thus not exposing the new html5lib to most of calibre).

Perhaps someone more familiar with python packaging in nix can explain why this works, but including the older html5lib after mechanize in the buildInputs list or using the vendored version does not?
