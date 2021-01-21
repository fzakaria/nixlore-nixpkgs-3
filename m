From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Thu, 21 Jan 2021 23:39:24 +0000
Message-ID: <76484.c765010755@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-765010755
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @S-NA Awesome! Any plans to start further work on this in a PR? I'm excited to try it!

Unfortunately I probably will not have the time to work on this to get it to a decent state any time soon. I would be happy if someone was able to turn the rough example into something that is suitable for merging. In the future if someone else does not get around to it, I will probably do it but as it stands, not any time soon, sorry.

> Not possible anyways because you cannot even build Nixpkgs' regular FF on Darwin currently. (Not even firefox-bin.)

This is nice to know but also is a bit sad.

> Speaking of variants, doesn't PGO make FF non-reproducible? If so, I think there should be a separate firefox-pgo package with a note in its description.

While this has been answered, I want to add on that I am unsure if Firefox is or was ever reproducible for nixpkgs. Has anyone actively build Firefox locally and compared it against the Firefox built on Hydra? [Upstream has a bug report](https://bugzilla.mozilla.org/show_bug.cgi?id=885777) which mentions that clang itself sometimes generates non-deterministic code. However, this is not to say GCC does not either especially with a code base as large as Firefox. Upstream does not rigorously test (if at all) Firefox built with GCC, so non-determinism might be going by unnoticed.
