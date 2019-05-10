From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Fri, 10 May 2019 06:56:13 +0000
Message-ID: <24844.c491178657@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-491178657
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another idea: rather than going into the deep, dark corners of the loader's behaviour, we could also generate a directory containing symlinks to all the libraries that libraries and executables inside a derivation's output use and make that the first entry in the rpath.

Advantages:
- Avoids quadratic search
- Doesn't rely on rarely-used behaviour of the loader
- Only uses rpath patching, which seems to be less buggy
- Maintains compatibility with `LD_LIBRARY_PATH`

Disadvantages:
- Feels ugly
- I think it'll take a bit more code to implement than some other solutions

Any other thoughts on this approach?
