From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable part of version instead of pname
Date: Wed, 11 Sep 2019 20:37:03 +0000
Message-ID: <68518.c530555222@nixpkgs.nixlore.dev>
In-Reply-To: <68518@nixpkgs.nixlore.dev>
References: <68518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68518#issuecomment-530555222
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue with where to place unstable probably comes from the fact that we use it for two different things:

* unstable variants of packages – should go to `pname`
* main package but version obtained from VCS (because the latest release is too old and broken) – should go to `version`

Nix makes it hard to tell which is which since it does not know any blessed attributes other than name, and `parseDrvName` only recognizes the first case.
