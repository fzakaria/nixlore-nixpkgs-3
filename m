From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run check phase by default
Date: Fri, 07 Dec 2018 21:25:40 +0000
Message-ID: <33599.c445370188@nixpkgs.nixlore.dev>
In-Reply-To: <33599@nixpkgs.nixlore.dev>
References: <33599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33599#issuecomment-445370188
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I have several more hundred patches that disable and fix those..., and I have not successfully built all of `release.nix` with this enabled yet, but you can grep `doCheck = false` to get an approximation on the current `master` (I build most of the basic stuff and most of non-qt desktop packages regularly with `doCheckByDefault` enabled).

My motivation for doing this was not research into statistics (which could be an interesting paper, I agree) but the fact that SLNOS overrides quite a lot of things (e.g. `libcardiacarrest` instead of `libpulse`) and debugging test failures helped to debug those (e.g. `libcardiacarrest` became absolutely perfect, IMO).

Actually, in my experience, the fact that tests "blink" between package versions is more of a problem. I added some more infra to my nixpkgs to check that derivations with `doCheck = false` actually fail tests and got somewhat depressed with the result. What failed before stops failing (which is good), what didn't fail before starts failing (which is depressing), and these changes are not monotonic between version updates.

With infra currently in `master` the result of enabling `doCheckByDefault` would be that the number of `doCheck = false` lines will grow without bounds until most packages will get them. That would be unfortunate.

In general, IMO, the main problem is that `doCheck` is just one bit of information. In my experience, that just doesn't cut it.

- I now think that `doCheckCross` should be a separate attribute (`false` by default) as I have yet to see a package where cross check succeed, and comparing build and host systems everywhere (e.g. when you need to make `doCheck` conditional on something, e.g. for bootstrap) is really ugly.

- Also, IMO `doCheck = false` should be split into `doCheck = false` (meaning "you can try, but running them will fail") and `doCheck = "never"` (or whatever, meaning "don't ever try to run those", e.g. see the expression for `numactl`, or packages that can't properly install after a failed `make check` (yes, the reality is just absolutely horrible.)).
