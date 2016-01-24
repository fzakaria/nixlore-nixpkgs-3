From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sun, 24 Jan 2016 18:25:31 +0000
Message-ID: <7701.c174327545@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-174327545
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge this yet. I have two important, mass-rebuild-inducing fixes: one for Qt itself, to take advantage of multiple outputs, and a second one for CMake, which fixes a bug where `preConfigureHooks` were not called for CMake projects. The fact that `preConfigureHooks` were ignored by CMake is the only reason CMake was compatible with the multiple outputs setup hook in the first place! So, I fixed that too, but I want to test these changes locally before I push them to the branch.
