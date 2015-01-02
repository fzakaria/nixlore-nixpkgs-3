From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add: XAPI (or Xenserver or XCP) + dependencies
Date: Fri, 02 Jan 2015 16:35:01 +0000
Message-ID: <5529.c68539897@nixpkgs.nixlore.dev>
In-Reply-To: <5529@nixpkgs.nixlore.dev>
References: <5529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5529#issuecomment-68539897
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, thanks for having a look at the PR!

So far Xenserver is only provided as ISO images, and it is currently being broken up into individual packages. Currently the Xenserver packages are only targeting Redhat based systems, Debian based systems are to follow. The build of the packages is done through a script on https://github.com/xenserver/buildroot . That repository is also the source of the additional files in the PR.

What I did was to take the RPM .spec files from https://github.com/xenserver/buildroot , and converted them into nix expressions. The additional files that you are asking about were copied blindly as I was just trying to get everything into a state where Xenserver/Xapi would compile. Some of the additional files are Redhat specific init scripts and won't work on NixOS, you're right. I intend to sort that out while writing the nixos modules for Xapi/Xenserver.
