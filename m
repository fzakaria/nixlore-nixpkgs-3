From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Live environment with nix store included in initrd
Date: Mon, 11 Apr 2016 21:12:12 +0000
Message-ID: <14538.c208563162@nixpkgs.nixlore.dev>
In-Reply-To: <14538@nixpkgs.nixlore.dev>
References: <14538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14538#issuecomment-208563162
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden I have a de-branded version of this work in https://github.com/NixOS/nixpkgs/compare/master...nshalman:netboot-v1
That commit doesn't currently credit you; please let me know if/how you want to be credited in a version to be turned into a pull request.

For my purposes I definitely need to do further work to see how easy it would be to eliminate the use of squashfs. I'm guessing that if built correctly my variant wouldn't need to ever invoke`switch_root` in the first place.

Testing of that netboot-v1 branch is very welcome. Further tweaks to it (e.g. moving the nouveau blacklisting from netboot.nix to netboot-minimal.nix) are also welcome.
