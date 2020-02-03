From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/openstack-image: add stdenv to image for nixos-rebuild
Date: Mon, 03 Feb 2020 17:17:56 +0000
Message-ID: <79141.c581521226@nixpkgs.nixlore.dev>
In-Reply-To: <79141@nixpkgs.nixlore.dev>
References: <79141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79141#issuecomment-581521226
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash wow weird, i tried exactly the same thing before opening my issue and that did not work because the `stdenv` that i added had a different hash than the `stdenv` that the vm wanted to build... but i am happy to see it working now!

That is odd. These type of tests aren’t easy to work on. For fixing up the amazon tests I landed up writing some hacky c++ using the nix api to print why things are required to be built, and slowly iterated until it didn’t require downloading anything. Fortunately this test is a lot less complicated.
