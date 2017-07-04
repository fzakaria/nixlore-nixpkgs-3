From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Unwrap Qt 5 packages
Date: Tue, 04 Jul 2017 06:29:45 +0000
Message-ID: <26336.c312791790@nixpkgs.nixlore.dev>
In-Reply-To: <26336@nixpkgs.nixlore.dev>
References: <26336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26336#issuecomment-312791790
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any immediate ideas about this seemingly non-sensical error of kdiff3? http://hydra.nixos.org/build/55590912
> Could NOT find KF5 (missing: Crash) (found suitable version "5.34.0", minimum required is "5.16.0")

Bisection on staging narrowed-down the range into this PR's commits; bad: fc72335570, good: 6beea32ab1.  Interestingly, it does build on master.  There's also a similar error for kdevplatform: http://hydra.nixos.org/build/55596900
