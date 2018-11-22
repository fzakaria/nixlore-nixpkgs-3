From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl depends on build-time perl
Date: Thu, 22 Nov 2018 18:40:24 +0000
Message-ID: <50921.c441101885@nixpkgs.nixlore.dev>
In-Reply-To: <50921@nixpkgs.nixlore.dev>
References: <50921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50921#issuecomment-441101885
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have mentioned that case #19965 talks more about the perl dependency.  In a nutshell, only `openssl.bin` has the perl dependency but `openssl.bin` is rarely required (most packages only need the lib).

But unfortunately this derivation builds everything.  `openssl.bin` should *probably* be separated so that when you are crossbuilding the openssl libs you don't also have to crossbuild perl.  All that said, that's a separate issue than the one addressed in this bug report.
