From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Sat, 13 Apr 2019 02:05:35 +0000
Message-ID: <59372.c482767472@nixpkgs.nixlore.dev>
In-Reply-To: <59372@nixpkgs.nixlore.dev>
References: <59372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59372#issuecomment-482767472
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you then go through all the `update.sh` files and remove the git commands? :)

I think I removed most of them when we parallelized the updater.

> We should probably also have the ability to attach derivations to be built and tests to be run as part of the updating process. And revert any changes if the builds/tests fail (or maybe it can already do that and I am using it wrong :D).

In GNOME, we use this for the menial parts of update process, expecting that the package might not build. The failures (most often dependency changes) need to be fixed manually but we still want to keep the commit.
