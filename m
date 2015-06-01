From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: fix version & locale directory
Date: Mon, 01 Jun 2015 18:22:50 +0000
Message-ID: <8106.c107662898@nixpkgs.nixlore.dev>
In-Reply-To: <8106@nixpkgs.nixlore.dev>
References: <8106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8106#issuecomment-107662898
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nativeBuildInputs` are for `buildInputs` that are only required at build time, not for linking or runtime. They are typically seperated out for the purpose of not having to compile build dependencies for the target architecture when cross compiling.

Not setting `DATADIRNAME`, the make variable never gets set so it generates garbage output in the form of `$out/@DATADIRNAME@` which is invalid.  Also `makeFlags` are not environment variables.
