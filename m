From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.21.0 -> 1.22.1
Date: Sat, 25 Nov 2017 08:56:21 +0000
Message-ID: <31982.c346927938@nixpkgs.nixlore.dev>
In-Reply-To: <31982@nixpkgs.nixlore.dev>
References: <31982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31982#issuecomment-346927938
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Are you building on NixOS or other Linux? With or without sandboxing? Could you attach the complete build log? Nevertheless, since bokeh builds on Hydra (and my machines), it should not be disabled in this PR. (I'm also trying to restore the support for Darwin by fixing the build of python.pkgs.selenium.)

To fix the build phase on Darwin, delete the line with `"--enable-clang"`. Then the build phase succeeds, but one of the tests fails… (I've confirmed that rust 1.21.0 builds fine on the same machine.)
