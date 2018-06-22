From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure on GHC cross compiler for armv7a-android-prebuilt
Date: Fri, 22 Jun 2018 04:23:20 +0000
Message-ID: <42333.c399316595@nixpkgs.nixlore.dev>
In-Reply-To: <42333@nixpkgs.nixlore.dev>
References: <42333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42333#issuecomment-399316595
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my experience:
- don’t use gold, unless you must
- don’t link dynamic, unless you must
- adding triples to the llvm-targets is fine, I did however think we had armv7 in there already

Lastly this is apparently caused by passing `-r` to the linker.  I do remember having somebodies with that as well, but can’t remember the details anymore.
