From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Thu, 22 Nov 2018 20:50:00 +0000
Message-ID: <19965.c441118145@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-441118145
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we add a flag `withPerlScripts ? true` to control the existence of `c_rehash`?

Context: I am working on a space limited embedded system.  I do need the 600kB binary found in `openssl.bin`, but I don't need `c_rehash` and its 50MB perl dependency.
