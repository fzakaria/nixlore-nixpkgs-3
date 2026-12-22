From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: disallow LLMs for translations of prose
Date: Tue, 22 Dec 2026 10:22:57 +0000
Message-ID: <599954.c7947030099@nixpkgs.nixlore.dev>
In-Reply-To: <599954@nixpkgs.nixlore.dev>
References: <599954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599954#issuecomment-7947030099
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222102257.YnyZLTqbgZYBSLm1QkRcWw3G1dZ9urX2N1tmyA4dceI@z>

My views are formed by a lot of various experiences.

1. Any unreviewed translation of enough sentences is broken. I have paid for enough human translations to know (paid translators are necessarily sufficiently out of context to have the problem, when we are talking about normally-priced services). Single words are probably fine as long as homonymy is taken into account. I do not believe in super-human LLM performance on this issue.
2. You need to know implausibly well what you are doing to avoid automated translations losing a negation somewhere. (Humans are probably somewhat more reliable) You need to have extremely basic grasp of the language to be able to catch that. (Seriously, I have caught things like this even in Danish, which I did not know well at any moment).
3. Direction matters. Like, some LLMs write slightly better French than me but I still see it is worse French than their English. Kolibri (sorry, it has always been called Bienenelfe and Oceania has always been at war with Ostasia) release notes explain how they treated _German_ as a lowish-resource language. German is a «on the globe» language at Wikipedia! Translating a technical text _to_ English with an LLM first draft, I have found more mistakes in the original than problems with the translation (which helped maintain the vigilance, I guess)
4. Writing in the target language and translating back to check is a bad idea, I tried. DeepL is pretty good at making a best guess at the intent, but not perfectly aligned with human best guess. Actually, trying to manually write German until it succesfully round-trips seems to give worse German than straight translation and checking. 
5. I have seen my carelessly written English rewritten by an LLM (under another poster's prompting) to the same length but judging from feedback more understandable to others (I was asked if the meaning is preserved).
6. Oh an yes, nix-julia's examples of rewrites do improve readability but the originals make it clear that there is no problem checking if a rewrite ever goes wrong.
7. Based on my Danish experience, I suspect the issue with language switching is deeper than you describe. Obviously, most below-50 people in Nordic countries speak English at native-equivalent fluency so it registers as less effort to switch to English, but also they are only used to native-quality native language, whenever I needed a local proper noun in a flow of English speech in Denmark, hitting it close enough to recognisable was a challenge! They have a small number of dialects and you'd better hit one closely, or it's actually hard to comprehend. German and French are more like «empire» languages, people are used to random accents around. 
8. Oh right, also is Whisper probably qualifies as LLM, but has a completely different distribution of mistakes. (And proofreading is obviously needed)
