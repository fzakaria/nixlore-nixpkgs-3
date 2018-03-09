From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 17:57:44 +0000
Message-ID: <36274.c371892990@nixpkgs.nixlore.dev>
In-Reply-To: <36274@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#issuecomment-371892990
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't speak to the docbook, but nixos.wiki is a happy and healthy source of pretty high quality information now, thanks to fadenb, lassalus, makefu, mic92, samueldr, and many many others.

While I appreciate the work, I don't like the idea. I think we already had a wiki before and saw what that turned itself into. The problem with wikis tied to software projects is that after initial wave of enthusiasm they get out of sync with the code even faster than the documentation that ships with the code.

Ask yourself. Your last ten nixpkgs problems. How many solutions to them were on the wiki? Somewhere else on the web? In GitHub issues? In the `git log`? I usually start by grepping the repo, the git log, and GitHub issues (I archive and index all of them, so searching them is easy) (in parallel with a simple script), 99.9% of the time I find the solution before the web browser window appears on my screen.

My point is that we should point users to places developers update directly, because that's where all the fish is. Unless nixos.wiki becomes a submodule of nixpkgs I will not touch it. (But if it becomes a submodule then I would ask why can't we just rewrite all nixpkgs documentation in a saner format and just assimilate the wiki up.)

In short, I think documentation related to nixpkgs usage should be in the nixpkgs repo itself, updatable simultaneously with the code, and browsable with just `grep`, `cat` and `git log`.

Arch and Gentoo Linux wikis and StackOverflow are, IMHO, nice examples of how things get outdated fast. Every singe topic I know anything about usually has a bunch of outdated info in the most prominent places of the articles/answers.

Philosophically, what I think is needed here are not wikis, but proper upstream documentation that is compiled into a typechecked hypertext. Bear with me for a second.

Imagine a world where all the documentation is written in `org-mode` format. The beauty of it is that not only it's easy to read and write, but it's also easy to parse (line-based) and it can be compiled to all the common formats like HTML or texinfo (I once wrote `wiki->HTML` converter in three pages `sed`, just for fun, org-mode is even simpler), and it supports references by GUIDs and a set of org-mode files can be checked for broken links automagically.

Now imagine that all upstream packages have proper documentation in said org-mode format. Now, not only can you refer directly to any piece of their documentation, but you can also build your own documentation by linking and including pieces of documentation from upstream projects and that could be compile-time checked.

I.e. imagine NixOS manual having something like

```org
* Setting up sound
** ALSA {{INCLUDESUBTREE|${pkgs.alsaLib}/share/doc/alsa/index.org}}
** JACK {{INCLUDESUBTREE|${pkgs.jackd}/share/doc/jack/index.org}}
** PulseAudio {{INCLUDESUBTREE|${pkgs.pulseaudio}/share/doc/pulseaudio/index.org}}
```

or

```org
* Setting up sound
** ALSA {{INCLUDESUBTREEBYID|ca45533c-1e07-413c-8a87-8b4d1e4cade3}}
** JACK {{INCLUDESUBTREEBYID|...}}
** PulseAudio {{INCLUDESUBTREEBYID|...}}
```

(`{{}}` are macros, nice names for them are up to debate) and the documentation build would then just check those links and fail if something gets out of sync.

But since the human race is not yet ready for this alien technology I prefer to put everything into a single repo and generate all kinds of usable documentation formats from it (not just HTML, see #11499).

(Also note that I didn't mention SLNOS even once in the above :])

> The risk of putting too much in this file is it is never updated again, making it drift further and further away from reality. I like the idea of putting _more_ information here, but want it to lead to updatable sources.

Then how about adding "review `nixos-generate-config`" to the release checklist. You do have release checklist, right?

> I didn't say it was completely worthless, just a bit much. 

Please elaborate what exactly is your problem here. The "galaxy"? How would you write it?

> +  # Note that you don't need to enable PulseAudio daemon to get either
> +  # of sound playback or software sound mixing. It will out of the box
> +  # over ALSA. If you do want to run PulseAudio daemon, however, you
> +  # may safely disable `sound.enable`.
> +
> +  # Also note that you can emulate PulseAudio API over ALSA for apps
> +  # that refuse to work over ALSA themselves by running them under
> +  # apulse. This way you can run one daemon less which benefits your
> +  # security (some people claim that PulseAudio codebase lacks in
> +  # quality to be connected to untrusted data sources like the browser
> +  # by default).
> +  #
> +  # environment.systemPackages = [ pkgs.apulse ];
>
> :-1:  but would accept `For more information, see nixos.wiki/something-about-sound...`

I don't understand which part you disagree with. Do you want me to stop mentioning `apulse`? Do you want me to stop informing users that, contrary to a common misconception, they probably don't even need to run PulseAudio daemon to get all the features they want. Both? (I'm not trolling, I honestly don't understand the argument.)

See above about the wiki.

> :-1: it shouldn't be near the top if they shouldn't touch it.

Ok, will fix.

> :-1: this file will be immediately out of date because nothing can update it.

Eh? "nothing can update it"? What?

If you mean keeping it in sync, then we can add some more markup to the file and the add some nixos tests that would check that different combinations of uncommented options evaluate or whatever.

> We shouldn't be talking about best practices or general techniques. This belongs in other documentation elsewhere. The parts about unfree software are universally true. The remainder of this should definitely not be in this config file, but instead in the documentation or wiki.

See above about the wiki.

However, on this and the rest of your :-1:s, I do see you point. I now see that, indeed, this is not the best place to present a bunch of stuff that gets updated frequently, GPU and DE stuff should be moved to the `configuration.nix(5)` manual and only pointers should be left here.

However, I feel that this argument does not apply to PA stuff above. Because that piece tries to resolve a common misconception born out of suckiness of ALSA documentation. Until ALSA gets a proper documentation we can refer to directly I would like the above piece about PA to stay there.

At the very least I want it to mention that you don't need PA for most sane things and refer to apulse for insane things. I'm ok with moving the snarky comments into the docstring for `apulse` package and halving the space it takes. Will that be agreeable?
