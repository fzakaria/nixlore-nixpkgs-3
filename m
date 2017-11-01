From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: strip embedded file name
Date: Wed, 01 Nov 2017 19:20:20 +0000
Message-ID: <31080.c341211339@nixpkgs.nixlore.dev>
In-Reply-To: <31080@nixpkgs.nixlore.dev>
References: <31080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31080#issuecomment-341211339
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The collision is indeed due to https://github.com/NixOS/nixpkgs/issues/2412#issuecomment-340356859.

If we would want to strip this filename then I think we should patch the interpreter like we did for `SOURCE_DATE_EPOCH`. We may also choose to rewrite it considering we know `$out`. That would not solve the collision.
