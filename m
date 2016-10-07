From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch*: print a trace warning about md5 deprecation
Date: Fri, 07 Oct 2016 22:20:31 +0000
Message-ID: <19334.c252374831@nixpkgs.nixlore.dev>
In-Reply-To: <19334@nixpkgs.nixlore.dev>
References: <19334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19334#issuecomment-252374831
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, we have `lib.warn`. OK, refactored the string splicing into `lib.fetchMD5warn` using `lib.warn`

`nix-env -qa` seems to print only one warning, the rest is inside non-recursed attrsets.
