From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Additions to the Idris platform
Date: Wed, 25 May 2016 21:45:16 +0000
Message-ID: <15706.c221717534@nixpkgs.nixlore.dev>
In-Reply-To: <15706@nixpkgs.nixlore.dev>
References: <15706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15706#issuecomment-221717534
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to work that well for the `nix-shell` use case. I'll investigate and reopen when it is solved.

EDIT: Apparently transitive dependencies are not handled very well.
You need to add the full list of dependencies in the `pkgs` field of the `ipkg` file for it to work perfectly, or Idris fails to import.
