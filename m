From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby build segfaults when nix-daemon runs inside a `ulimit -s 300000`
Date: Thu, 14 Jun 2018 22:19:37 +0000
Message-ID: <41997.c397455698@nixpkgs.nixlore.dev>
In-Reply-To: <41997@nixpkgs.nixlore.dev>
References: <41997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41997#issuecomment-397455698
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this with both the nixpkgs-17.09 gcc 6.4.0, as well as with the CentOS gcc 4.8.x compiler. Both failed without the `ulimit -s unlimited`. 
From what I've read in the forums, this issue has popped up in one form or another for ruby builds in the last six years, so it's probably not something that can be solved in the context of nixpkgs. What surprised me the most, was however the "impurity" involved with setting `ulimit -s unlimited` outside of nix-build.
