From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] gnupg: change default keyserver to non-SKS
Date: Wed, 03 Jul 2019 16:45:27 +0000
Message-ID: <63964.c508170242@nixpkgs.nixlore.dev>
In-Reply-To: <63964@nixpkgs.nixlore.dev>
References: <63964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63964#issuecomment-508170242
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your precisions! For import-clean, I took the idea from the ML, and assumed it was being tracked upstream already -- thank you for pointing out that it wasn't and actually starting tracking it.

As for NixOS' “attribute names,” it'd be basically equivalent to providing both the current `gnupg` as well as a `gnupg-patched` that would include a patch that makes `keys.openpgp.org` the default; so that by default things stay stable but simple user action could replace one with the other.

I think that we now have as much information as we could have, and the last thing we need to do is choose, for the last ~4-5 months 19.03 will live, between Scylla and Charybdis.

@lheckemann @samueldr Do you have enough information to make a choice here? I think it'll be hard to gather a consensus around the one best option, but hope everyone will agree that both paths are about as bad, with both pros and cons for each.

If other people want to give an opinion on the matter without not-yet-mentioned arguments, I suggest using emojis on this comment:
* :heart: for “let's change the default keyserver”
* :rocket: for “let's use `import-clean`”
* :tada: for “let's use [`self-sigs-only`](https://lists.gnupg.org/pipermail/gnupg-users/2019-July/062171.html)”
* :eyes: for “let's do nothing and wait out the ~4-5 months with lots of hope” (well, this path also exists and is going to be more “stable” than the other two so I can't not put it here, but I must say it doesn't really play in the same league as the two other choices to me)
