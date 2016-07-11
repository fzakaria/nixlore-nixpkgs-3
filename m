From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin-osd: init at 0.1.0
Date: Mon, 11 Jul 2016 15:47:33 +0000
Message-ID: <16792.c231775824@nixpkgs.nixlore.dev>
In-Reply-To: <16792@nixpkgs.nixlore.dev>
References: <16792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16792#issuecomment-231775824
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem with ChangeLog; autoreconf is running `automake --add-missing --copy --force-missing`, which appears to absolutely require a few of the standard files, like AUTHORS and ChangeLog.  And since this package doesn't have them, it fails.

My quick fix is a preAutoreconf hook to touch ChangeLog; it's kind of ugly, but works (and is still cleaner than manually reconfiguring).
