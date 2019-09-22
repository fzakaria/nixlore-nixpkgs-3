From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ledger_agent, trezor_agent and keepkey_agent packages
Date: Sun, 22 Sep 2019 14:58:25 +0000
Message-ID: <69153.c533889159@nixpkgs.nixlore.dev>
In-Reply-To: <69153@nixpkgs.nixlore.dev>
References: <69153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153#issuecomment-533889159
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback @mmahut @worldofpeace, please take another look.

> > I'll rephrase your suggestion to make sure I understood; is the aim to have a `pythonPackages.trezor_agent` define a single python package, that can be referenced in three top-level packages as follows?
> 
> That is correct.
> 
I couldn't figure out a way to achieve what you suggested here..

The issue is that the `buildPythonPackage` definition uses `fetchPyPi` to pull down the specific library, one of the ones below depending on which package we're building:

* https://pypi.org/project/trezor-agent/: 0.10.0
* https://pypi.org/project/ledger_agent/: 0.9.0
* https://pypi.org/project/keepkey_agent/: 0.9.0

Because the top-level packages now are just using with `python3Packages; toPythonApplication foo_agent;` (thanks for the suggestion @worldofpeace), I don't see how to avoid having three python packages for the three pip projects we want to pull down.

As an aside, the listed versions above are the latest that have been published, but at https://github.com/romanz/trezor-agent the latest published version is 0.13.1.

cc @romanz, would it be possible to publish the latest release to pypi.org as well?

> 
> > Also, do you (and/or @np?) want to be added as a maintainer to these top-level packages? (I'm fine not being a maintainer too btw, depending on your preference, just put myself there in this PR to get things started.)
> 
> Sure, yes, please. More maintainers the better :)

Cool, I've added the two of you and myself (`hkjn mmahut np`) to all three packages:

* `trezor_agent`
* `ledger_agent`
* `keepkey_agent`
