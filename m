From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Search path fixes, v2
Date: Sun, 17 Apr 2016 19:47:44 +0000
Message-ID: <14694.c211098084@nixpkgs.nixlore.dev>
In-Reply-To: <14694@nixpkgs.nixlore.dev>
References: <14694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14694#issuecomment-211098084
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks OK to merge for me, but first I'd like to gather feedback on an idea briefly described in https://github.com/NixOS/nixpkgs/pull/14694#issuecomment-210045152. In more details:

Right now we are slowly moving through splitting more and more packages. Also, we have a lot of packages that refer to other packages' outputs explicitly for various reasons, like `FOO_PATH = "${foo}/bin/foo`. This would break when `foo` is split (well, in this case it would not break after #14766 but then it would break `${foo}/include`). So, to simplify splitting packages in future new code would likely be written to abstract over split outputs, as it is already written now; for example, `FOO_PATH = "${foo.dev or foo.out or foo}/include"`. Of course writing this manually is too cumbersome, so this PR introduces `lib.getOutput` which covers all the details you need to consider (i.e. `outputUnspecified`, checking `out` and so on). However, writing `lib.getOutput "dev" foo` everywhere is cumbersome too, and so (arguably) is `lib.getDev foo` (or `stdenv.lib.getDev foo`!).

What I propose instead is to add several most popular attributes to all packages _by default_. They would point to needed outputs in case the package was really split, and would be an alias if it wasn't. I think the most used ones are `lib`, `dev` and `bin`. Of course there are more, but those are 95% of cases (subjectively -- I don't have numbers) of all "explicit usage" (i.e. not in `environmentPackages`, `buildInputs` or other places which can implement their own choosing logic). This would simplify described problem to just `foo.dev` without pulling `lib` and using a function.

What do you think? I'm willing to try to implement that if people are interested.
