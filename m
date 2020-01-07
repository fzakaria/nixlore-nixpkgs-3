From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc-1.17.0 fails to build
Date: Tue, 07 Jan 2020 20:25:49 +0000
Message-ID: <76973.c571756235@nixpkgs.nixlore.dev>
In-Reply-To: <76973@nixpkgs.nixlore.dev>
References: <76973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76973#issuecomment-571756235
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-J` flag is the only possibility to get the tzdata path into the library.
See https://github.com/dlang/phobos/blob/v2.090.0/std/datetime/timezone.d#L2013 for the code in the library.
Where the file is doesn't matter but I don't see any better location as $PWD for now.
