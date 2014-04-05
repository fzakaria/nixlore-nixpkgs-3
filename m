From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: Handle change in prepublish semantics
Date: Sat, 05 Apr 2014 16:42:51 +0000
Message-ID: <1351.c39643545@nixpkgs.nixlore.dev>
In-Reply-To: <1351@nixpkgs.nixlore.dev>
References: <1351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1351#issuecomment-39643545
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This depends on the definition of "most" I think.

Most node things I use (especially things that have binary bindings) does not work out of the box with nixpkgs. I have to override these in an ugly way. https://github.com/bluescreen303/bluenix/blob/master/pkgs/overrides.nix (scroll down to nodePackages)

These overrides work, but I don't see a nice way to put them back into nixpkgs to unbreak the node drivers for mongodb and rethinkdb. As these packages don't do anything wrong (according to npm standards), `wontfix` might be a bit harsh.
