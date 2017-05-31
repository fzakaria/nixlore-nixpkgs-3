From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Wed, 31 May 2017 04:13:42 +0000
Message-ID: <26144.c305077793@nixpkgs.nixlore.dev>
In-Reply-To: <26144@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144#issuecomment-305077793
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the [qwt framework name was a relative path](https://gist.github.com/lukeadams/c28f83033e86fe7ca4956be838f029f5). Using `install_name_tool -id` to repair the Darwin qwt framework (in the qwt* packages) seems to fix the linking issue, removing the need for `install_name_tool -change` in the gnuradio builder! I'll be pushing the fixes to my branch soonish, and they should permanently resolve the 196 test failure (and resolve the issue in future for qwt-dependents on Darwin). 😄 

I'm wondering if it might be helpful to create a darwin post-build hook that searches for issues like this, something like `find $out \( -name '*.dylib' \) -print -exec sh -c 'otool -L {} | awk "!/nix/" ' ";"` (although the `-name '*.dylib'` section needs to account for unnamed (i.e. in *.framework files) or misnamed (i.e gnuradio's use of *.so for shared libraries on Darwin) library files

unrelated to above:
- since I couldn't really tell from the contributing docs, would you prefer if I pushed all of these little changes as their own commits, or should I rebase them before pushing to my branch? I been rebasing before pushing previously, but can see how that may make it more difficult for reviewers to tell that I made a change...
- if `bin/gnuradio-companion` fails with `KeyError 'options'`, remove `~/.gnuradio/config.conf`
- again with Python: somehow create pythonEnv and patch the shebang on the examples, since wrapping *.py files causes imports to fail
