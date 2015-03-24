From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxx[abi]: use clang-override stdenv to build
Date: Tue, 24 Mar 2015 22:16:14 +0000
Message-ID: <6942.c85715151@nixpkgs.nixlore.dev>
In-Reply-To: <6942@nixpkgs.nixlore.dev>
References: <6942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6942#issuecomment-85715151
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I think I've found the root of the issue, which is that our `stage1.cc` is our only reference to apple's cli-tools. Thus, when overrideCC replaces `stage1.cc` with `clang`, we lose all of the apple cli-tools that we need to finish building the stdenv.

Adding the cli-tools to the `initialPath` ought to resolve everything properly, testing now.
