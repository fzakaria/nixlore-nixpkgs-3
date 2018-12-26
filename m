From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix build by using internal gtest
Date: Wed, 26 Dec 2018 16:15:52 +0000
Message-ID: <52928.c449988110@nixpkgs.nixlore.dev>
In-Reply-To: <52928@nixpkgs.nixlore.dev>
References: <52928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52928#issuecomment-449988110
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using vendored builds will requires network access during the build and that's not allowed in restricted build on Hydra. You could try to implement download using `fetchurl`. The easier way is to just use `symlinkJoin` like it's done everywhere else in the expression.
