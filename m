From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Mon, 23 Oct 2017 16:52:35 +0000
Message-ID: <30670.c338723981@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-338723981
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like `ccWithPackages` but feel that we should not completely break out-of-shell compilers either, and breaking standard library counts as this. It feels inelegant to me that our "wrapper" that traditionally is used to make a piece of software work would be "incomplete" in sense that software still can't be used. Also, I don't know of any other compiler or interpreter that we have that can't be used on NixOS if without extra libraries (e.g. to run vanilla scripts or small benchmarks -- of course `(ccWithPackages clang [])` could be used for that but still... feels good to have an intuitive meaningful default).
