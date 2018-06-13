From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-{8.2.2,8.4.2}: fixups mostly for 2-stage cross, musl
Date: Wed, 13 Jun 2018 23:03:56 +0000
Message-ID: <37598.c397115385@nixpkgs.nixlore.dev>
In-Reply-To: <37598@nixpkgs.nixlore.dev>
References: <37598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37598#issuecomment-397115385
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally GHC just builds a single cross compiler and that's this. Here GHC builds a cross compiler which builds a native compiler, a process that is only possible because the target platform is very close to the build platform (i.e. can run musl binaries on linux with glibc for most things). General compilation is limited to a single-stage build.
