From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.28_=E2=86=92_3.30?=
Date: Wed, 14 Nov 2018 09:46:56 +0000
Message-ID: <45950.c438601481@nixpkgs.nixlore.dev>
In-Reply-To: <45950@nixpkgs.nixlore.dev>
References: <45950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-438601481
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fairly straightforward, find files with `gir` extension, then use xpath to get the `shared-library` attribute of the relevant element. If we want the validation to be robust, we would need to add something like Python and libxml to the closure. That should not be an issue, since they are already pulled in by `gobjectIntrospection`.
