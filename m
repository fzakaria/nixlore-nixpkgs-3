From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xzoom: fix version
Date: Tue, 29 Oct 2019 03:16:38 +0000
Message-ID: <72178.c547237977@nixpkgs.nixlore.dev>
In-Reply-To: <72178@nixpkgs.nixlore.dev>
References: <72178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72178#issuecomment-547237977
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I believe there's the .24 because of the patch?

yes, it's the version of the debian patch. debian itself still uses the upstream version "0.3"

>I do notice exherbo has p24 which I guess means patch 24.

yes, i think that's the case

>It probably should be in the version string to signify that it's in fact different

maybe, maybe not. it should at least be consistent. i think we don't have a policy for that currently.

but at the same time we have many distro specific patches and still use the official release versions. so i proposed to do it here also...

Do you know a good version scheme to have additional external patches included?

"0.3.24" would be very bad. it implies that its an official version number. and what if that official version get's released?

What if there are multiple patches? bash for example has 23 patches! https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/shells/bash/bash-4.4-patches.nix
