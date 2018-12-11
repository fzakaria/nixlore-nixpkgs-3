From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Tue, 11 Dec 2018 04:35:21 +0000
Message-ID: <29661.c446069345@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-446069345
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all -- I think I've got it working here, anyone want to try? https://github.com/codedownio/nixpkgs/commit/4c43464a5acbba7e61b475718b64a7365cdea906

Seems to work, I was able to run `./cling '#include <stdio.h>' 'printf("Hello World!\n")'`.

It's sort of regrettable that we have to build a special version of `clang`/`llvm` rather than use the one in Nix already, but since `cling` uses its own special patched branch of these I guess there's nothing for it...
