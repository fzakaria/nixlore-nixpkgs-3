From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Tue, 30 May 2017 08:02:37 +0000
Message-ID: <25898.c304804535@nixpkgs.nixlore.dev>
In-Reply-To: <25898@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#issuecomment-304804535
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pypi2nix` currently generates the python requirements nix expressions in a file that also contains a lot of pypi2nix specific expressions which are useless in the `nixpkgs` repo. So, I just proposed to generate all of these expressions in one dedicated file. This file is called `requirements_generated.nix`. It is imported by the main pypi2nix nix expression but could also be used alone in a `nixpkgs` application.
