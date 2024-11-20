From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub is not reproducible when export-subst is used
Date: Wed, 20 Nov 2024 09:06:49 +0000
Message-ID: <84312.c2487961752@nixpkgs.nixlore.dev>
In-Reply-To: <84312@nixpkgs.nixlore.dev>
References: <84312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84312#issuecomment-2487961752
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clean trees are also a `git archive` behavior, so we can reasonably expect GitHub to keep behaving as it does.

`fetchFromGitHub` could fall back to `git archive` as a contingency, but I wouldn't bother to build that now, because it would slow down normal failures.

EDIT: the limitation on `export-subst` is documented at https://git-scm.com/docs/gitattributes#_creating_an_archive. Note that `export-ignore` does apply to trees.
