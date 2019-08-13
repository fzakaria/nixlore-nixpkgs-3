From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/raspberryPi: use buildPackages for conf builders
Date: Tue, 13 Aug 2019 16:15:14 +0000
Message-ID: <66535.c520903095@nixpkgs.nixlore.dev>
In-Reply-To: <66535@nixpkgs.nixlore.dev>
References: <66535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66535#issuecomment-520903095
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not this this is correct. ```system.build.installBootLoader``` will be run on the cross system, so you should not use buildPackages here, otherwise, ```nixos-rebuild switch``` will get the wrong execution format. There could be a corner case here I have not considered, but I thought we got them all set correctly in #62333.

More discussion on this at https://github.com/NixOS/nixpkgs/pull/62318

/cc @illegalprime @kampka
