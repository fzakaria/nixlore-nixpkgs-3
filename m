From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple backup test suite, bup: enable make test
Date: Mon, 16 Sep 2013 11:47:18 +0000
Message-ID: <967.c24504294@nixpkgs.nixlore.dev>
In-Reply-To: <967@nixpkgs.nixlore.dev>
References: <967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/967#issuecomment-24504294
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excerpts from Peter Simons's message of Mon Sep 16 11:54:19 +0200 2013:

> I am sorry, but I don't think that this expression is particularly
> "easy to read".
> AGAIN. I didn't ask you to judge the easiness of reading of this
> expression. Once you understand the concept once it is easy to read:

{ 
  ver1 = {
    items
  }
  ver2 = {
    items  such as buildInputs
  }
{
  // shared items such as buildInputs, meta, and the like
}

names like preConfigure, buildInputs etc get merged automatically.

But I'm not up to discsussing this again. I've been agreeing on
this running the risk getting out of control in complicated cases.
And I commented it accordingly. Having duplicate code can also become a
mess.

Everybody new to this topic can read up details here:
(start by reading at "Its still true" which is probably the most
complete write up):
https://github.com/NixOS/nixpkgs/pull/310

Opninions are different, some people think C is easier than Haskell.
Other think something else. I don't care.

I asked you to compile it once on your machine to test the 
"make check" which was the cause you asked for reverting my first
commit.

I'd like to focus on this common sense:
- running one or two test suites is better than running none.

And I'd like to limit my collaboration to this topic.
I've talked that you can discuss the style with me.
But _first_ stop blocking improvements and do your task:
Compile it once and see whether you have a problem because it was
you requesting that this gets resolved - but you in fact
prevented me from doing so be causing the revert without
making it possible to cause one rebuild on hydra first.

I hope that everybody agrees that having a test case is more important
than a minor style detail.

Thanks
Marc Weber
