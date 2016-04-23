From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Sat, 23 Apr 2016 13:07:17 +0000
Message-ID: <14907.c213737371@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-213737371
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you forget to put $var into env or make a typo somewhere, any @var@ occurrences just won't be substituted.
> We might make substituteAll check afterwards that no such references have remained.

How about files where `@something@` is intended to be left as-is? It’s the classic “symbol-space used by multiple layers” problem.
