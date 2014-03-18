From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document why versionedDerivation should not be used
Date: Tue, 18 Mar 2014 15:13:57 +0000
Message-ID: <1957.c37944534@nixpkgs.nixlore.dev>
In-Reply-To: <1957@nixpkgs.nixlore.dev>
References: <1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1957#issuecomment-37944534
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are multiple related things:

1) common.nix is fine for the kernel, but for small packages its just bloat causing IO load (noticeable unless using SSD).

2) python-packages does get passed "python" argument (which is somewhat like version) returning python libraries. Whether or not you think this is a similar case depends on the view.

3)
I agree that I also "abused" versionedDerivation to submit "unfinished" work eg in the neko case.
I didn't have time to test that the apache neko modules and tora module worked - but I made sure they build. It took me maybe 2 hours to digg into the neko build script, understand why and how header files didn't get found, rewrite the "opt-out sed scripts" to nicer "opt-in" module list.

In that case the "versionedDerivation" doesn't want to tell the world "use git", it wants to tell the world "if you need, it could be build this way". How much is such information worth?

4) Talking about the cups case: would a "versionedDerivation" be acceptable for a transition period so that people can report whether they have trouble with a newer cups?
In fact that "wacky needs to be tested state" is what I used it for. I mean I cannot remove older cups unless people report they are happy with 1.7.x. And that's is what I submitted the pull request for - so that people using older canon printers can print at all.
I personally feel its so much more important than whether versionedDerivation is used or not.

5) From user point of view my PHP all-packages.nix implementation looks like this:

```
php = callPackage ../development/interpreters/php { };

php5_3 = php.override { version = "5.3.x"; };
php5_3fpm = php5_3.override { sapi = "fpm"; };

php5_4 = php.override { version = "5.4.x"; };
php5_4fpm = php5_4.override { sapi = "fpm"; };

php5_5 = php.override { version = "5.5.x"; };
php5_5fpm = php5_4.override { sapi = "fpm"; };
```

thus all important attributes which are meant to be used by users are still explicit (they are just more like the python-packages style).

Trying to understand the importance for the nixpkgs project at global scope:

This also is about how much fuzziness do we want in nixpkgs.

I agree that versionedDerivation is "lazy" which could be considered both feature or bug in some cases.

I don't get payed for this work at all at the moment.. Should maintainers judge work only based on "small unimportant policy violations" - or should they try to judge whether the contribution helps nixpkgs or not.

Do we want users being able to print, or do we want them to think they can print, start a printing job, then find that only 30% of the page got printed then start to wonder how much more things just don't work in nixpkgs eventually move on to "ubuntu" because printing just works there ?

Thus what about just documenting versionedDerivation that its fuzzy, wacky, and code depending on it eventually should be rewritten the way Eelco provides, but that it also just helps "getting the job done" and that everybody is welcome to spend his/her time on rewriting this code  (for no benefit?)

For those who want to discuss/test the cups patch: The most important change is the the new pipeline is based on pdf rather than ps. I think working on the remaining issues (such as making test page be printable, testing pdf/ps printing from console and such) is eventually more important than discussing versionedDerivation. I agree its only my view.

At the moment I have more urgent problems in my life which is why I'm fine with those patches getting rejected for the versionedDerivation policy violation. Just trying to tell you that you might still want to pick up some of the work. Closed pull requests are less likely to be found by people who want to pick such issues up eventually. Thus closing some (like cups) for policy reasons is fine, but I don't think its helping nixpkgs.

Thus which is the best way to document that some partial work has been done on updating cups then? Create a wiki page and reference the closed pull request - create a issue like this ?
