From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have two maven builders!
Date: Tue, 08 Dec 2015 10:36:21 +0000
Message-ID: <11546.c162843771@nixpkgs.nixlore.dev>
In-Reply-To: <11546@nixpkgs.nixlore.dev>
References: <11546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11546#issuecomment-162843771
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, `maven-build.nix` only works outside of chroot because it fetches the deps during the build. `build-maven.nix` is made specifically to work with `mvn2nix-maven-plugin` and most of the code there is dedicated to dependency management which `maven-build.nix` doesn't even handle.
