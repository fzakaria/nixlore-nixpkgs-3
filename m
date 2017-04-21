From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binder and pybind11 packages
Date: Fri, 21 Apr 2017 16:12:31 +0000
Message-ID: <25065.c296234432@nixpkgs.nixlore.dev>
In-Reply-To: <25065@nixpkgs.nixlore.dev>
References: <25065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25065#issuecomment-296234432
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got binder to build, and it seems to be working. The next issue I have is having it find headers. One can pass -I for includes and such. 

Ideally, I would like it to support NIX_CFLAGS_COMPILE, making it more useful in a Nix expression. Therefore, I used wrapCC. Unfortunately, that seems to unset `-fexceptions` again.
