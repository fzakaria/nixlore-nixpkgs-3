From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: disallow LLMs for translations of prose
Date: Mon, 14 Dec 2026 21:59:58 +0000
Message-ID: <599954.c7715298955@nixpkgs.nixlore.dev>
In-Reply-To: <599954@nixpkgs.nixlore.dev>
References: <599954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599954#issuecomment-7715298955
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214215958.bWdv4SgHZielu3xgCPorcQTNTYLuo74iWwpTPDavEYs@z>

In a technical sense there's nothing forcing the use of English as the lingua franca, but you have to admit that it's the language that the vast majority of discussions around Nix are conducted in. There are for sure sub-communities that speak different languages (I myself am in both German- and Chinese-speaking ones, but trust me, English is still a very key part of the loaned vocabulary even in those communities — have fun trying to explain what a "derivation" or a "fixed point" is, without dropping back to English!) but that doesn't defeat my point that all things considered, Nix is still a very heavily Anglophone project, and we won't dethrone English as the lingua franca any time soon — the manuals are in English, the website is in English, nix.dev is in English, etc.

Also I'd like to remind you that machine translation software existed long before LLMs using other NLP methods. While "classical" machine translation is somewhat hard to find nowadays, I don't think it's fair to just condemn an entire class of tools just because of LLMs. Frankly to me the only thing that has substantially differentiated LLMs from classical ML, aside from output quality and context space, is the whole "agentic" angle that allowed bots to run amok completely without supervision, but that AFAICT is not the problem being addressed here.

To put it more succinctly, I object to any proposal that seeks to blanket ban *all* forms of machine translation, which is the diff as shown in this PR.
```diff
- * Use of machine translation is exempt from the requirement to understand the translated output, and from the ban in the ["Use of LLM output in prose" section above](#use-of-llm-output-in-prose).
-   However, the requirements of appropriate confidence in the original text, responsibility, and disclosure still apply, and you are encouraged to additionally include the original untranslated contribution.
```
As it currently stands, it is simply too discriminatory to people who do not speak English at a proficient level. If the diff is changed so that only LLM-assisted or automated or "sloppy" responses are banned, then I would be happy with the change. You have to have some leniency for people from other backgrounds who didn't grow up in an English-speaking environment. Not doing so is simply being exclusionary.

As an anecdote, the Nix users I've met in China have on average the best English-language proficiency out of all the other Linux communities and user groups I've ever been in, which is (IMO) an artifact of how high up the bar already is for using Nix. If the documentation can be hard to parse for native English speakers at times, you really have to have a strong grasp of the language already to make it through as a non-native. We don't have to make our users' lives even harder by adding even more barriers to entry just to participate in our communities using the de facto common tongue.
