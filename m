From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure on GHC cross compiler for armv7a-android-prebuilt
Date: Fri, 22 Jun 2018 13:24:51 +0000
Message-ID: <42333.c399441266@nixpkgs.nixlore.dev>
In-Reply-To: <42333@nixpkgs.nixlore.dev>
References: <42333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42333#issuecomment-399441266
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> don’t use gold, unless you must.

I need to push back on this a bit. I would strongly encourage anyone, particularly those on ARM, to use gold rather than bfd ld. The latter has at least two significant bugs (e.g. #16177) which essentially amount to silent miscompilation. These have cost a enormous amount of pain. Gold has its fair share of bugs as well, but in my experience they are generally less of the hair-graying variety.
