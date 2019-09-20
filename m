From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Fri, 20 Sep 2019 15:47:29 +0000
Message-ID: <15931.c533608993@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-533608993
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/development/libraries/boost/generic.nix#L155-L157) does currently also break coverage reports using gcov/lcov/gcovr where boost is a dependency, because gcov thinks it needs to search for `include/boost` in the local directory instead of in the nix-store.
