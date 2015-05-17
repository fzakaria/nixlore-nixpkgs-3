From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novaImage: infinite recursion when using nix-build (nixos-unstable)
Date: Sun, 17 May 2015 13:34:32 +0000
Message-ID: <7869.c102804639@nixpkgs.nixlore.dev>
In-Reply-To: <7869@nixpkgs.nixlore.dev>
References: <7869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7869#issuecomment-102804639
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently made a modification which should highlight from where this infinite recursion is coming from.  Can you clone this repository, and use nix-build with the path to the `nixos` directory of the clone.

The --show-trace option should have one extra line, which will report which argument of which module is causing this issue.
