From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sat, 29 Apr 2017 22:12:30 +0000
Message-ID: <24733.c298197735@nixpkgs.nixlore.dev>
In-Reply-To: <24733@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#issuecomment-298197735
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>That piece goes here.
>
>> Speaking of what to use — I agree with your point in the FF PR about
>> running browsers in separate UIDs; I would actually prefer running
>> different browser windows in separate UIDs, but some changes in Gecko
>> break SlimerJS, I am not sure if there are more breaking changes to
>> come, and a new Firefox instance with a fresh profile takes some time
>> to start. Is there any better way to do lightweight Gecko than what
>> SlimerJS does (using WebKit and Blink seems to be a contribution to
>> the establishment of «IE 6.0» 2.0, which I would prefer to avoid)? Or
>> maybe I just miss a way to build a Firefox instance with
>> heavy-at-start-up features removed.
>
>If SlimerJS only needs XUL to work (I hope it does) you can try building
>only the XUL part and see if that helps.
>
>See `./configure --help` in nix-shell for this derivation.

Well, SlimerJS with full-Firefox-as-XULRunner works OK-ish, but right
now target=blank has bugs because some API has been changed and it is all
complicated.

The speed complaint was about full-Firefox-as-Firefox.

Maybe I should learn to configure Conkeror (I am a Vim user, and I also
want one-window-per-page so that I manage it with StumpWM and so on)

>On a philosophical level, I wholeheartedly agree, but are there any
>options that don't require months of human time to do and years to
>maintain? I naively hope that Servo is going to be better.

What I have learnt about game theory and organisational practice tells
me that Servo is not going to be. In the sense that there were hard and
interesting problems that they wanted to solve and they needed something
they can rebuild from scratch for that; they have succeeded in many
areas.  Now they either need to plunge a ton of resources into the
boring task of hunting the moving target of the Living Standard, or they
need to solve the complicated problem of piecewise integration of their
tools and their solutions with Gecko. They have started doing the
latter, and I expect that at some point the former project will be 
declared unrealistic. Of course, the resulting Gecko won't be the Gecko
we know now, but neither will it be Servo as extrapolated from the 
current state of Servo.

Maybe as long as Firefox is XUL (or when it moves to HTML, same 
difference, actually) I could try auto-editing the XUL files in omni.ja
and nuke references to the parts I don't need, then nuke references to
the corresponding JS initialisation… not sure how much that would cost.
