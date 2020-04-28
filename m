From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aflplusplus: 2.59c -> 2.64c
Date: Tue, 28 Apr 2020 18:32:59 +0000
Message-ID: <85950.c620782021@nixpkgs.nixlore.dev>
In-Reply-To: <85950@nixpkgs.nixlore.dev>
References: <85950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85950#issuecomment-620782021
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure were still going to need to bind the afl tools to their underlying compilers, if you run `strings` on the resulting afl-clang-fast binary you can see it has references to the `llvm-9.0.0` package, but that package doesn't actually have `clang` only llvm utilities.
