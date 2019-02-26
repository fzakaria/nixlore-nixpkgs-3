From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use C++ 11 for MySQL 5.7 to fix build in mac
Date: Tue, 26 Feb 2019 08:17:36 +0000
Message-ID: <56384.c467341025@nixpkgs.nixlore.dev>
In-Reply-To: <56384@nixpkgs.nixlore.dev>
References: <56384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56384#issuecomment-467341025
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can see that c++ 11 is used (as opposed to which version?)

Clang 6 has updated the default c++ from 98 to 14, but on Darwin we still use Clang 5. (Is there a github issue about updating the default LLVM on Darwin? Related: #49402, #39986.)

> Can you elaborate a bit on how this solves the issue?

Protobuf 3.6 has dropped support for c++ older than 11: now all packages that use protobuf need -std=c++11 or newer.

@veprbl Maybe mysql does not declare that it needs C++ 11 because by itself it does not…
