From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Wed, 26 Oct 2016 10:16:17 +0000
Message-ID: <19859.c256306349@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256306349
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think it's a conflict with math.h: `cmath` calls `math.h`. With clang 3.7, it probably loads `math.h` from the same directory as the calling include, so the libcxx version. With 3.8, it loads the `math.h` that is searched in the order of the command line paths, so it loads the `math.h` from the glibc...
