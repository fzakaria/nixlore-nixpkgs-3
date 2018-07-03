From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Require 2FA for all committers
Date: Tue, 03 Jul 2018 20:16:12 +0000
Message-ID: <42761.c402279645@nixpkgs.nixlore.dev>
In-Reply-To: <42761@nixpkgs.nixlore.dev>
References: <42761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42761#issuecomment-402279645
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c

> As I have already mentioned, there are not only fully libre smartphone apps available in F-Droid (not requiring Google Play Services and working well on LineageOS)

I implore you to show me a reasonably secure (either with no radio, or with free firmware for radio modules) device that can run LineageOS.

> `oathToolkit`

Wait, so you're saying that I can use `oathToolkit` + `zbar` in place of a smartphone?

I assumed it required some specialized hardware, like those proprietary smartcards smartphone have builtin (SIM-card is one of those, replaceable, most have others non-replaceable ones, e.g. for Google/Apple Pay, hiding data they collect about you away from you, etc, Macs have "memory chips of unknown purpose" on their motherboards too, btw).

But if I can just run `oauthToolkit` + `zbar` to emulate 2FA on my laptop, then

- I retract the handcuffing argument,
- I ask what is the point of all of this then exactly?

So, right now with GitHub I mostly use ssh with proper 2FA, when using HTTP interface I copy-paste my random password from `pass` that lives in a different VM from the browser.

After this change (if I would ever get commit access to NixOS) when using HTTP interface I would need to first copy-paste my password from `pass` as usual, run `zbar`, copy-paste the result to dom0, feed result to `oauthToolkit` and then copy-paste the output of that into the browser VM again.

Seems like 0.33x the efficiency with 0 more security to me.
