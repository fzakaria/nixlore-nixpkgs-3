From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Thu, 10 Dec 2015 23:12:47 +0000
Message-ID: <11557.c163782752@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163782752
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooooof, that’s a lot of stuff to cover!

I’ll try to keep it short and in order to be easier to read, will introduce headers. I’ll write from the PoV of civil law jurisdiction and when I’m talking about the US (or any other) jurisdiction, I’ll explicitly refer to it.

### Copyright holder vs authors; why copyright notice

First of all, you don’t need to write anywhere that you hold the copyright in a work to actually hold the copyright – you get that automatically on creation.

Authorship belongs to the author (i.e. physical person who actually wrote the code) and in pretty much all jurisdictions this is a moral right is non-transferable.

On the other hand, in pretty all jurisdictions that I’m aware of you can assign your moral rights with a non-exclusive or an exclusive licence. In the US e.g. you can assign your full copyright as well.

What the notice of who is the copyright holder does is that you let people know who has the exclusive rights in the work. This is important because for pretty much anything legal relating to the work (e.g. code contributed in a commit) you have to ask the copyright holder(s) for permission (e.g. a FOSS licence). They are also the ones who are allowed to sue an infringer of the licence. It is not a legal requirement to have them, but can have legal implications if you don’t.

Since an author can assign their copyright or give an exclusive licence to someone else, it might be that the author and copyright holder are not the same person. Case in point: @eduarrrd is the author of this patch, but Google Inc. is (presumably) the copyright holder in his work here.

In short:
- you list **authors** because it’s their moral right to be attributed (they can demand to be named, they can keep it under a pseudonym, they are permitted not to give a monkey’s)
- you list **copyright holders** because you want others to know who they have to ask for additional permissions or deal with

### Automation

I’m a huge fan supporter of automation, especially is such tedious tasks that prevent people from concentrating on the main/important task at hand.

But, a simple _git commit = authorship = copyright_ is simply not true and has a potential to mislead.

For starters, as explained above, the author and the copyright holder are not necessarily the same person.

Then there is the issue that people who commit don’t necessarily have their Git set up correctly for that or are committing other people’s works – e.g. if someone copies some code from elsewhere. Then there is also the issue of what happens if your commit hasn’t added anything (e.g. you reverted a commit).

But even if we fix both of those issues, the problem remains that not all commits are copyrightable – the usual tests are that it has to show enough originality and be a large enough contribution. What exactly both are is still open for discussion and it would ultimately be up to the judge to decide. If someone fixes a simple typo, they would very likely not hold copyright in that file. On the other hand, if someone rewrites or adds a complex function multi-line that would very likely trigger copyright. The border cases of course are what if a) it’s a long, but no-brainer fix or; b) it’s a ingenious one-liner.

I hope that at some point we’ll have an agreement within the IT industry what’s copyrightable and what isn’t, but I fear that it might be a too complex issue to be fixed under the current copyright laws. I think much lobbying and persuasion is still needed for first the companies and later the countries to agree what is the best effort in identifying the right authors and copyright holders in a FOSS project. Currently it’s just too complicated.

Regarding trusting Git for such info, in the Linux kernel community (and some others), they do use what they call [Developer Certificate of Origin](http://developercertificate.org/) to sign off contributions. There is [more info about in on elinux](http://elinux.org/Developer_Certificate_Of_Origin) and instructions with a repo you can clone and use in [wking’s signed-off-by repo](https://github.com/wking/signed-off-by). Keep in mind that the DCO only solves the problem of making sure that the code getting into the project – providing everyone follows the DCO rules when committing. The DCO handles only the inbound non-exclusive licence.

### Assignments, exclusive and non-exclusive licences

For more detail see https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163024136

But in short:

@hrdinka is correct that in many jurisdictions (e.g. Austria, Germany, Slovenia, etc. etc.) you are unable to assign your full copyright.

What you can do is assign your material rights, or at the very least give an exclusive licence. With this, you effectively give the licensee / recipient of your licence all the material rights. Basically this means that you give the licensee / recipient and only them the right to do whatever the hell they want to with your code. This includes the right to re-license and to sub-license (sometimes in the form of “additional unlimited non-exclusive licences”). Most importantly this means that you lose all your rights to distribute and licence your own work to others – unless and only as long as you now get it from a FOSS licence the whole project is licensed under, as everyone else does.

To compensate for that loss the [FLA](https://fsfe.org/activities/ftf/fla.en.html) and some other CAA/CLA include a “licence back” clause which gives you (the original copyright holder) a non-exlusive licence of the very same breadth. In effect this means that you can still do what the hell you want with your own code; while the entity that holds the copyright or exclusive licence has the same rights to distribute the whole project. The difference is only that the new entity has the exclusive right to e.g. sue an infringer or change the licence of the project, without needing to ask all authors.

In the FLA there are also some other checks and balances on how to make sure you don’t get screwed over – like (automatic) termination of the copyright assignment / exclusive licence, if the entity breaches trust and doesn’t publish the project under a FOSS licence any more.

So far I have seen only [ContributorAgrements.org][] come close to the protection the FLA offers to developers, if you select the right options in the chooser of course.

Currently both the FLA and ContributorAgrements.org¹ as well are being re-evaluated and if all goes according to plans should see an update in the next year or so. 

### Copyright notice in `LICENCE` file

If we‘re talking about https://github.com/NixOS/nix/blob/master/COPYING – the copyright notice there explains that the FSF is the copyright holder of the _text_ of the GPL. That needs to stay there and has nothing to do with who is the copyright holder (even less the author) of Nix.

If we’re talking about https://github.com/NixOS/nixpkgs/blob/master/COPYING – the copyright notice there implies that it’s about who the copyright holder of nixpkgs.

—
1: I am working on the FLA update – that is my LL.M. thesis. Regarding ContributorAgreements.org, I am not part of their team, but have heard that they are also reviewing theirs.
