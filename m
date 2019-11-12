From: "robashton" <robashton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libX11 dev-dependency in intel-media-driver causes runtime problems
Date: Tue, 12 Nov 2019 10:45:58 +0000
Message-ID: <73236.c552839590@nixpkgs.nixlore.dev>
In-Reply-To: <73236@nixpkgs.nixlore.dev>
References: <73236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73236#issuecomment-552839590
X-GitHub-Login: robashton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After playing around and repeatedly running my little test, I narrowed it down and everything actually works just fine patching the iHD driver.

The intel samples themselves need re-writing with patchelf if they're to run, but my *own* code works fine out of the box - presumably because I'm not doing anything special and everything is being built sensibly within a nix-shell context.
