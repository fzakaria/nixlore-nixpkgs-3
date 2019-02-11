From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocoapods: 1.5.3 -> 1.6.0
Date: Mon, 11 Feb 2019 03:16:33 +0000
Message-ID: <55471.c462210022@nixpkgs.nixlore.dev>
In-Reply-To: <55471@nixpkgs.nixlore.dev>
References: <55471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55471#issuecomment-462210022
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about? worked fine without asking for password and also you should be sure that everything is fresh installed (and removed)

```
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p bash ruby bundler bundix

BUNDIX_CACHE=$(mktemp -d)

rm Gemfile.lock
bundler install --path $BUNDIX_CACHE
bundix --bundle-pack-path=$BUNDIX_CACHE

rm -rf $BUNDIX_CACHE
rm -rf .bundle

```
