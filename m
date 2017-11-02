From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloc: fix build
Date: Thu, 02 Nov 2017 00:37:04 +0000
Message-ID: <31106.c341284252@nixpkgs.nixlore.dev>
In-Reply-To: <31106@nixpkgs.nixlore.dev>
References: <31106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31106#issuecomment-341284252
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I did not plan to fix them myself, so it would be great if you can do all of them. This does not warrant one commit per package, feel free to fix everything in one commit. Note that `setSourceRoot = "sourceRoot=$(echo */ekrh/src/)";` is correct even if the output of `echo */ekrh/src/` contains spaces (which it does not), and `export` is neither needed nor desirable, so you might prefer this variant. I'd appreciate it if you could also tackle [`dmd`](https://github.com/NixOS/nixpkgs/pull/31004#issuecomment-341053183): giving appropriate `name` attributes to invocations of `fetchFromGitHub` should be enough.
