From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matplotlib: declare missing runtime packages
Date: Sat, 19 Mar 2016 21:18:14 +0000
Message-ID: <13939.c198786658@nixpkgs.nixlore.dev>
In-Reply-To: <13939@nixpkgs.nixlore.dev>
References: <13939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13939#issuecomment-198786658
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is not going to be possible with Nix. With Nix you declare an environment along with a set of packages.

Now I am trying to understand why you think this isn't possible with Nix. A profile is an environment! So the interface between the server and environment have to be pure, why? This is a huge limitation if I have to rebuild and restart the server every time, what if I need to use data the process have created in memory, depending on what I do, saving that takes effort. Another concern, rebuilding services in nixos requires you to have root access.

If you count with propagatedBuildInputs, nix-shell pulls in build dependencies. I don't know if it should be counted.

I found how perl deals with runtime deps in nixpkgs, see  https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/perl-modules/generic/builder.sh.
This is like setting propagatedUserEnvPackages = propagatedBuildInputs, unless already defined. This should be done for python too.
