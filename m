From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Sat, 04 Aug 2018 14:02:47 +0000
Message-ID: <44439.c410451643@nixpkgs.nixlore.dev>
In-Reply-To: <44439@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-410451643
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I think the second commit of this PR (added after I noticed the ofborg check failed) should do the “updating the validation scripts” part :)

---

@aszlig To me, the point of `meta.tests` is to be run before accepting a package update into `nixpkgs`, indeed, given unit tests are (I think?) supposed to be run in the `checkPhase`. The aim is mostly to allow a single test (like here the OpenSMTPD test) to serve for two derivations (here, `opensmtpd` and `dovecot`) :)

I think a scheme, like you put forward, of tying tests to a NixOS configuration, would be useful too, but I'm not sure it'd fit the same aim, as your scheme appears to be more oriented towards individuals accepting (or not) a channel bump as an upgrade :)

Basically, here I'm using a NixOS test because that's all I have to smoke-test that OpenSMTPD / dovecot appear to be working relatively consistently (ie. are able to talk to each over on something that at least look like resp. SMTP and binary-MDA). It's not particularly tied to NixOS in my opinion, but NixOS is (currently) the only testing framework that we have :)

---

@Profpatsch Your proposal appears much more complete than mine! would you rather I close this PR and you open one about it, or I include your changes into mine?

Also, there are still one point I'm not fully comfortable with with your `check-meta` update (apart from the `foo` attribute, that I guess is a WIP test element?): `isVmTest`.

There are two types of test I can think of off the top of my head that could be used right now:
1. NixOS tests
2. Dependencies (eg. a library setting a light dependency as a smoke test to check it hasn't completely broken its API)

And potentially in the future, there could be a testing scheme that doesn't require a full-blown NixOS system, like the one @7c6f434c proposed (test category 3).

I think the filtering could be done along two axes:
1. How long does it take to run the build? (the equivalent of your `isVmTest`, I guess, but test category 3 could also potentially take long)
2. Should tests be recursive? (ie. should the tests of the test packages be executed? this could be useful for test category 2, eg. `openssl` could declare `curl` as a recursive-test, and `curl` would have a test that checks it against an https `nginx` -- this would smoke-test that the API of `openssl` appears not to have broken enough to break `curl`)

I'm not completely sure about case 2 (it could be done by directly including the test case for `curl` against `nginx` for instance), but I think anyway `isVmTest` could (should?) be renamed `isSlowTest`.

What do you think about this? :)

---

I've added the still-to-do points to the top post, will try to get some done tomorrow :)
