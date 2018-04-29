From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Replace netcat-openbsd with libressl
Date: Sun, 29 Apr 2018 21:36:39 +0000
Message-ID: <39634.c385283818@nixpkgs.nixlore.dev>
In-Reply-To: <39634@nixpkgs.nixlore.dev>
References: <39634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634#issuecomment-385283818
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer: Be sure to note this in the release notes, because this is incompatible with `openbsd-netcat`. Most options are compatible, but for example there is no `-q` option in the version from libressl. The latter already breaks our [hibernate](https://github.com/NixOS/nixpkgs/blob/ff3fe105f209a5e934b4062a9259e1e0cc587c8e/nixos/tests/hibernate.nix) test, so this should have a release note entry so that people are aware of this.

In the meantime, I'm going to fix the hibernate test...
