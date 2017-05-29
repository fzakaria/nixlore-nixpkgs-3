From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix RPATH
Date: Mon, 29 May 2017 14:21:16 +0000
Message-ID: <26201.c304672149@nixpkgs.nixlore.dev>
In-Reply-To: <26201@nixpkgs.nixlore.dev>
References: <26201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26201#issuecomment-304672149
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman: note that --shrink-rpath only removes rpaths where needed dependencies are not found. It does not scrub rpaths as such.

In this case, --shrink-rpath is ineffective because one or more of the libraries it's looking for is still available at the /tmp path.

Also note that @dezgeg's comment indicates that the next patchelf release will resolve the issue, which would allow this to be done properly tree-wide.
