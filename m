From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: util-linux `look` searches for `/usr/share/dict/words` which does not exist
Date: Thu, 24 Feb 2022 21:27:24 +0000
Message-ID: <16545.c1050281281@nixpkgs.nixlore.dev>
In-Reply-To: <16545@nixpkgs.nixlore.dev>
References: <16545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16545#issuecomment-1050281281
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#158034 has been merged :partying_face:

To use it simply set `environment.wordlist.enable = true` in your configuration.nix.  The default is sane.  It sets the `$WORDLIST` variable (which is used by `look` by default) to the default wordlist in the `scowl` package, which as mentioned upthread is the wordlist package used in many popular distributions by default.

As far as I am aware, this is everything needed to finally put this issue to bed, so I'm going to close this issue.  Special thanks to @pennae and the rest of the folken in the NixOS Dev Matrix Chat for guiding me through the process of making my first module.  Thanks to @rissson for giving me a review.  And thanks @Synthetica9 for the merge.
