From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support building outside of the store
Date: Thu, 18 Dec 2014 05:30:39 +0000
Message-ID: <5379.c67443101@nixpkgs.nixlore.dev>
In-Reply-To: <5379@nixpkgs.nixlore.dev>
References: <5379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5379#issuecomment-67443101
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does [--no-out-link](http://nixos.org/nix/manual/#idm47361538158384) satisfy the requirement? Nix-build will still write to the store but then the GC will delete it. I've been wondering if this should be the default for nix-build, since the command has little use outside of testing.
