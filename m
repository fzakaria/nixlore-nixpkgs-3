From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of `throw` in all-packages.nix breaks nix-build with almost no information given
Date: Wed, 09 Aug 2017 16:44:52 +0000
Message-ID: <28076.c321312907@nixpkgs.nixlore.dev>
In-Reply-To: <28076@nixpkgs.nixlore.dev>
References: <28076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28076#issuecomment-321312907
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only case in which I could see this happening is if your `nix-build` invocation is trying to build an attrset that includes all of our packages. Are you not passing `-A` into it, or is an attrset somehow sneaking into the thing it sees? If `nix-build` encounters an attrset it'll try to build derivations as keys, so if you're re-exporting nixpkgs somehow, you'll see the behavior.

As an example, I've been using `nix-build -A foo` against nixpkgs (it's my primary way of testing things I contribute) for ages since that `throw` appeared and it's never caused me issues.
