From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 11:44:16 +0000
Message-ID: <34023.c358943523@nixpkgs.nixlore.dev>
In-Reply-To: <34023@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#issuecomment-358943523
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is bin-package-db?

This used to be a core package in GHC 6.x, I think. It never existed on
Hackage, so we should probably keep the assignment to "null" because
some packages refer to it as a dependency and the package set won't
evaluate if the name is missing.
