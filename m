From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple backup test suite, bup: enable make test
Date: Mon, 16 Sep 2013 13:44:40 +0000
Message-ID: <967.c24510417@nixpkgs.nixlore.dev>
In-Reply-To: <967@nixpkgs.nixlore.dev>
References: <967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/967#issuecomment-24510417
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: The last time I tried "caring about other opinions" almost lead
to a personal crisis (the parallel building patch) and caused a major lock-in to me.
We all remeber the "no reply is no ok" advertised by ludo that time,
but no serious replies.
To survive I have to stop caring. We also have different opinions
about the Haskell package implementations and so on.
The last time the patch was reverted because the test failed. I asked you to build it
once on your machine, because I cannot reproduce the failure. Don't you agree that
we should get the big points right (make the test case work) before getting
lost in details?

@edolstra sry, there are no release versions
at the moment. So hashes is all we have.
Can you make a better proposal?
The problem is that I don't want to change the default version,
because obviously Peter is using it - and switching the
version could do harm. So it will not be me doing it.
The new version is still much closer to a release so its worth keeping
and trying for that reason.

About feeding usptream: I cannot babysit upstream,
because nobody is paying me for doing so.
I still want to know that my backup is likely to work.
So writing an about 100 line test suite was the only doable way for me.
And I thought that others could benefit from it, too. That's why it was
important to me to contribute the code.

Maybe the result is that I cannot afford contributing such code
at the moment because you have different expectations and different priorities.

I agree that the perfect way to go would be create a new repository, 
move the test code there and then run the script within the checkPhase
asking upstream of those projects to use this test suite for testing, too.

Would this be accepted? This will take much more time and will provide
no immediate results which I required.

I want to ensure that basic backup/restore feature works as advertised
before using a tool. And I want to ensure that it stays that way.
The only way I can do so _in reasonable time_ is by writing it myself
or review every patch submitted upstream.

Eelco please elaborate which solution you'd prefer. Eg would
creating an external repo hosting the test code and still using it in a check phase
be a better solution? This would only change the location of the code, not the code itself.

On the mailinglist there were strong hints that bup caused trouble to to Matjis,
At least my patches talk about it and try to narrow down use cases where it might appear

Can't we just add a comment 'this is work in progress" and spend our time on the perfect solution?
Something like "test different backup systems and benchmark them" - eg also allowing to
test / benchmark the btrfs solution sent to the mailinglist which eventually will be one future anyway.

Then we can collaborate on writing a draft, accept that, and get it done.
Then we can rewrite this code again.

@edolstra @peti Which backup systems are you using and which
of those do you want to be part of such a more generic backup test suite?

Maybe let's wait 3 days, let's do some brainstorming about how to make nixos
truly outstanding in the backup testing area, too. So just write down how you'd like
such a test suite to be implemented for nixos.

I totally agree that my solution is quick & dirty, but gets its job done. I mean when it passes
I know that symlinks, big and small files get backed up and that I can restore them.

I'd like to spend more time on implementing HTTP interfaces for nix,
so that perl/python/haskell/ruby/ like cases can be handled in a nicer way:
By trusting a server which provides package information.

Using "rvm" to install ruby packages or implement other hacks is no
option for the future. We didn't even get seriously started with
the java/scala world. There is still a lot to do. Again, it could just
be my priorities being different from yours which is
something I have to accept.
