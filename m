From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby packages installed in system env step on each other
Date: Fri, 28 Oct 2016 15:00:41 +0000
Message-ID: <18778.c256944260@nixpkgs.nixlore.dev>
In-Reply-To: <18778@nixpkgs.nixlore.dev>
References: <18778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18778#issuecomment-256944260
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default bundlerEnv installs all the listed gems bins into it's output derivation. If the bundlerEnv uses `pname` instead, then the version is derived from the gemset.nix and only that gem's binaries are exposed. I expect some issues for gems who have runtime dependencies but most of them should be ok like that.
