From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Add gotty
Date: Sun, 20 Sep 2015 11:08:40 +0000
Message-ID: <9923.c141775621@nixpkgs.nixlore.dev>
In-Reply-To: <9923@nixpkgs.nixlore.dev>
References: <9923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9923#issuecomment-141775621
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo @lethalman The binary `${gotty}/bin/gotty` refers to `/nix/store/f8wvc00zgjlgrsh6wj7v1nbjp6vr7k25-go-1.5.1` which is obviousely wrong. I don't know how to change the build to fix this, though.

---

Setting environment variables in the `configurePhase` does not work and overriding the `buildPhase` kills the build completely.
