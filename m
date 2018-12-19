From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.graphviz: hardcode path to graphviz's bin/
Date: Wed, 19 Dec 2018 14:59:04 +0000
Message-ID: <52523.c448624756@nixpkgs.nixlore.dev>
In-Reply-To: <52523@nixpkgs.nixlore.dev>
References: <52523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52523#issuecomment-448624756
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the fact that `pythonPackages.pydot` needed fixing after removing `graphviz` from `pythonPackages.graphviz`'s `propagatedBuildInputs` is quite exemplary for why having it in there was harmful: People add `pythonPackages.graphviz` to some packages' `propagatedBuildInputs` even though they only depend on having `graphviz` in the path.
