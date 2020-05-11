From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-darwin: now with 50% less LLVM!
Date: Mon, 11 May 2020 22:56:45 +0000
Message-ID: <87583.c627008862@nixpkgs.nixlore.dev>
In-Reply-To: <87583@nixpkgs.nixlore.dev>
References: <87583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87583#issuecomment-627008862
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git checkout single-llvm
Already on 'single-llvm'
Your branch is up to date with 'Gaelan/single-llvm'.

$ nix-store -qR $(nix-build . -A stdenv.__bootPackages.stdenv) | grep bootstrap
/nix/store/2ws9cmamvr7xyvdg4d2nnd1bmr1zjrrq-bootstrap-tools
/nix/store/9aa2rfiacjka8kvrg17ryyb6lhk5n62x-bootstrap-stage4-binutils-wrapper-
/nix/store/pm9jimjpvjpq0v9jsyswz5h35mx2bxi7-bootstrap-stage4-clang-wrapper-
/nix/store/rn1r46nyp4qfjhjbyysl91l0g1rv0q2l-bootstrap-stage4-stdenv-darwin

$ nix-store -qR $(nix-build . -A stdenv) | grep bootstrap

```
