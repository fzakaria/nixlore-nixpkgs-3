From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonMinimal: don't include site-customise
Date: Thu, 12 Mar 2020 17:29:06 +0000
Message-ID: <82405.c598315703@nixpkgs.nixlore.dev>
In-Reply-To: <82405@nixpkgs.nixlore.dev>
References: <82405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82405#issuecomment-598315703
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/77610#discussion_r365928307.

For bootstrapping llvm I added a minimal [`python/boot.nix`](https://github.com/NixOS/nixpkgs/blob/dd5fd3b1ffafce509cc499099923f46467f62045/pkgs/development/interpreters/python/cpython/2.7/boot.nix) stripped as much as possible. Making the expression completely separate introduces a little bit of duplication but has the advantage that the regular expression, setup-hook, etc. can be changed freely without having to re-bootstrap.
