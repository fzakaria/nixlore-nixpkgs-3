From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dirvish: init at 1.2.1
Date: Sun, 10 Feb 2019 11:45:20 +0000
Message-ID: <55488.c462125440@nixpkgs.nixlore.dev>
In-Reply-To: <55488@nixpkgs.nixlore.dev>
References: <55488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55488#issuecomment-462125440
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winpat 

1. Absolutely! Thank you for up-streaming this.
2. I don't mind much either way. I contribute where I can but haven't taken maintainership of anything yet.
3. Things I noticed wrong with my version:
   - `executables` and `manpages` include strings with spaces and rely on shell word splitting. Should be `[ "a" "b" ]`, not `[ "a b" ]`.
   - `rsync` is an unused buildInput. It's runtime only, and added via an explicit wrapper.
   - `cat a` followed by `cat b` might as well just be `cat a b`
   - `buildPhase` creates `$out/bin`, which it doesn't use, then `installPhase` also creates it.
