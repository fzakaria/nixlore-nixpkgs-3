From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: move darwin ad hoc code to darwin patch
Date: Sat, 25 Aug 2018 00:55:17 +0000
Message-ID: <45512.c415917452@nixpkgs.nixlore.dev>
In-Reply-To: <45512@nixpkgs.nixlore.dev>
References: <45512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45512#issuecomment-415917452
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But we call `compile.sh`, not `scripts/bootstrap/compile.sh`. `bazel_build` in `scripts/bootstrap/bootstrap.sh` also forwards any arguments, so we might reimplement the pieces of `compile.sh` we need so we can call it directly, it should come out to a couple of lines long since `compile.sh` is only about 100 lines and most of the lines are comments and error messages and handling different environments. What do you think?
