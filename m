From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Sat, 11 Jan 2020 15:04:05 +0000
Message-ID: <77507.c573324397@nixpkgs.nixlore.dev>
In-Reply-To: <77507@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507#issuecomment-573324397
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar

Yep, will do.

@andir

> the patches

SLNOS changes are laid strictly on top over upstream tor-browser. Your problem is that GitHub is sorting patches weirdly. Clone the repo with git and you'll see each branch having exactly three patches with reverts on top of https://git.torproject.org/tor-browser.git upstream. (Except for the new "hacky" branch having four.)

> a few people that are maintaining it outside of Nixpkgs

Sure, but what's alternative? IceCat is both technically inferior to tor-browser, uses lots of patches that constantly break so that `make-icecat` can't be run over anything except the version it was specifically made for (which also takes hours, since it goes over the whole source to search and replace Firefox -> IceCat and similar), and is maintained by a single person. SLNOS/tor-browser (until now) had three trivial reverts over well-maintained upstream.

> not a "Tor Browser"

That's a valid concern, but until now it was exactly "Tor Browser" without the "Bundle" part. With version 9 now I'm considering reverting more stuff. So now it might make sense to give it another name, maybe. But before version 9 it was exactly what you should have expected from having installed "Tor Browser" as a normal UNIX app.

> Can we remove `tor-browser-7-5` and `tor-browser-8-5` if they aren't supported anymore? What is the argument to keep them?

7-5 can run old plugins. The ideas is to remove 8-5 on the next update unless somebody reports an issue with 9-0.

> So, it has bundle related patches reverted

Yes.

> and has therefore less fingerprinting surface?

Strike out "therefore". Less fingerprinting surface compared to Firefox, ~same compared to upstream Tor Browser Bundle.

> I usually hear the argument that you should use the upstream tor browser bundle binary to reduce fingerprinting.

Yes, that's a valid argument. Thought, I doubt the difference between the binary version and this can really be discerned by any web apps since this does not change anything in the UI and builds with the same configure flags. But if you want to be absolutely certain, then yes, you should use the original binaries (e.g. in the case somebody can distinguish the version of libpng used by the build or something like that, which, I'm sure, is not as impossible as it sounds).

> Are we able to point to those patches? I'd be interested to see them but going throught the commits manually suggests that they might not always be on-top of the tree but burried somwhere further down.

Set both upstream and the SLNOS repo with as remotes on a single git repository, run `git log --all --graph`.

> This sounds dangerous to me. You are already changing the profile location in one of the patches.

The idea was to make the smallest possible change, and before version 9 it was pretty much Firefox as it should have been, so it made sense, kind of. But now it might make sense to rename it, maybe. There would be quite a problem with profile migration, thought.

> This sounds like very opinionated talking. It might be generally accepted that having more isolation is better I do not think this kind of statement should be here.

Why not? I don't think it's false, and it's an advice, not a law, or something.

> If you should not run it as the same user or on a VM why aren't we providing the tooling around that? I think that would be reasonable if that level of isolation is suggested. I am running Firefox in different namespaces as well but would never expect that from others unless there would be the required tooling for users to deal with it.

I tried in #36274. In general, the problem that we can't do that without some OS support. Users can't setuid between non-root users in UNIX, kernel sandboxes and VMs need also need some OS setup.

> Arguably most people would expect a `tor browser` to use nothing but `tor`.

As noted above, maybe. Before version 9 "Tor Browser" did not require tor daemon, thought, so it was a fair name, IMHO. I'm open to suggestions how to call this thing now.

> Also: Shouldn't this be moved into the TB related default configure flags? Is this special about this version of TB?

I wanted this to be a noop for the older versions. Also, what if we decide we want the version with the launcher? So, for now, I decided to keep it outside of the `common.nix`.

@flokli

> like icecat, but better

Yes, that's pretty much the idea. I imagine "Tor Browser Bundle" was designed to be "tor daemon + launcher + Firefox configured for it by default", but then it turned out that Firefox is not actually a very good browser for private browsing, which spurred the whole "Tor Browser" thing (which is an unfortunate name, since "Tor Browser" did not require tor daemon until version 9). But then they started integrating too much stuff into there (for the obvious reason that most their users run Windows and nothing is ever easy to do the right way on Windows), which spurred SLNOS/tor-browser, which tries to undo the damage.
