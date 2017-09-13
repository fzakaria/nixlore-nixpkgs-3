From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting -u in stdenv to catch invalid variables
Date: Wed, 13 Sep 2017 14:52:10 +0000
Message-ID: <29296.c329193141@nixpkgs.nixlore.dev>
In-Reply-To: <29296@nixpkgs.nixlore.dev>
References: <29296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29296#issuecomment-329193141
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually we do. I did merge https://github.com/NixOS/nixpkgs/pull/28057. Careful use of `set +u` prevents package's hooks from also being `set -u`'d, as that would be a huge breaking change.

I would be for doing that too, but this will be a significant undertaking. This is probably best paired with Nix defining env vars (it doesn't right now), so that more variables are always defined.
