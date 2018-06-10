From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move from GitHub long-term
Date: Sun, 10 Jun 2018 12:55:17 +0000
Message-ID: <41448.c396047115@nixpkgs.nixlore.dev>
In-Reply-To: <41448@nixpkgs.nixlore.dev>
References: <41448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41448#issuecomment-396047115
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp

> ... experience ... intelligence ...

I think intelligence is generally overrated, experience is the key.

You see, I find it strange that we expect our users to

- have an actual computer (not a locked-down fake one),
- use Linux/BSD (<10% desktop market share),
- install nix on it (or install NixOS, which has no conventionally "user-friendly" installer),
- know enough git to pull channels (or learn nix wrappers over that).

We also expect our contributors to know enough git to rebase between releases (see top README in the repo).

But when it comes to project management we suddenly assume that we have to dumb it down because our developers _can't_ use anything except a web browser in the most default config. I find it ridiculous. Sure, it is highly probable most of them _didn't_ use anything else, but I'm sure if they learned git-rebase they can handle git-format-patch.

>>> we gracefully received a free discourse instance: https://nixos.trydiscourse.com/.

As I said above, I have no claims about using Discourse for #users ML. I have a problem with it being used for development. #users and #nixos IRC channel are _support_ (as are StackOverflow, commercial support, phone support, etc etc). When people donate their time to answer questions for free I can only respect that and I think they have a right to use any tool they want for it. But I think they themselves would agree that it would be prudent to do support in a way that can be archived and indexed for deduplication of efforts, which would be nice to have of Discourse.

> developer tools

To be more precise about what I have in mind, I highly recommend looking at the system notmuch uses for bug and patch tracking https://nmbug.notmuchmail.org/status/. That whole page is just a set of filters over notmuch ML maintained by a simple tagging system of https://notmuchmail.org/ itself and a companion script https://notmuchmail.org/nmbug/ for collaborative tag editing and syncing via git.

I.e. Mailman ML + git repo with (MessageID -> [tag]) mapping + nmbug to make that repo easy to maintain + notmuch for actual filtering + some HTTP bling for the web page.

It feels like this is what @7c6f434c wants tagging system on GitHub to be. You can have it today. Well, I'm sure NixOS scale will need some tweaks to the HTTP bling (e.g. paging :]), but notmuch itself can handle millions of messages without a hitch.

> government

I heard (and like) a theory that all arguments in software development are either

- about tiny things without real consequences (aka bikeshedding) (no need to give examples here),
- come from the lack of shared context/information between arguing parties (e.g. PulseAudio discussion).

Humanity already invented the tools to solve both: elected officials and courts.

- Both parties present their arguments to elected maintainers (of appropriate privilege level > privilege level of both parties),
- the elected maintainer/committee of maintainers discuss them and make a decision,
- when parties disagree about the result of that, the whole thing goes into a court of higher level,
- finally, if nothing helps, the highest court of odd number of members takes a vote and the unhappy party sucks it up (or makes a fork).

I think having elections would be a good start. If we had that I would immediately bring up the

- PulseAudio issue,
- systemd and service abstraction layer issue (which is the main reason of existence of the SLNOS fork),
- some Python infrastructure design issues which I constantly argue about with @FRidh

up to an informed vote.

> We have a person who could do that, and he sometimes does (on various topics). Unfortunately, there are too many questions where people try to get the opinion of the same person, and he doesn't always have time to explain the position, let alone actually answer requests for clarifications (and there are signs there is not always enough time to look into the details beforehand).

Which is why we need elections and courts.

I recently started tagging nixpkgs PRs that were killed with "this needs to be an RFC" and similar. Sure, something like an RFCs can be useful to make a well-researched argument, but I'm sure I'm not the only one who feels that "make an RFC" for a three-line change in the core is a kind of "go away, I don't want to think about this right now", especially since https://github.com/NixOS/rfcs/tree/master/rfcs has _no_ accepted technically substantial RFCs. Filtering indexed GitHub with 'from:"that person" and "RFC"' in notmuch is quite revealing.

Should we make an RFC for elected government? :)
