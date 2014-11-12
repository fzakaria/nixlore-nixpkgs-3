From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An experience with NixOS.
Date: Wed, 12 Nov 2014 04:56:44 +0000
Message-ID: <4952.c62670288@nixpkgs.nixlore.dev>
In-Reply-To: <4952@nixpkgs.nixlore.dev>
References: <4952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4952#issuecomment-62670288
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A person with the handle thoughtpolice doesn't want anyone to use mean words or to be critical of a project he is involved with?

No, actually. It's because I'm a developer who works on other open source projects (several for my job), and realistically I have better things to do than deal with annoying people telling me and other people in the projects I work on to go fuck themselves - which substantially decreases my motivation to deal with said project in the first place. Indeed, my respect lies with the NixOS developers, and not you. So you'll have to forgive me if I find you annoying, but that's life sometimes.

This should be pretty plainly obvious (as opposed to your quite rude assumption of my motivations and presumably willful misinterpretation of it, as if it would help your position). But apparently it needs to be spelled out to some people who are seemingly incapable of understanding these aspects of social interaction and why their behaviors might be considered harmful. Which I believe are pretty clearly alluded to in my original posting.

Of course, I'm not about to succumb to such belittling tactics by people like you - that would only prove such tactics work to drive people away, ultimately harming everyone. So I'm afraid the feared Orwellian Thought Police of NixOS™ is here to stay -- much to your great despair, I imagine. Be afraid - be very afraid!

---

That said, this bug is a bit convoluted. Really there are several things going on here, based on your original description:

  1) The emacs package is missing several things, including:
    - Infopages are not built by default.
    - PDF/postscript viewing doesn't work.

  2) Dependencies for Emacs are unclear, although as I explained before, we should have all of these readily available. They merely follow different conventions for naming/meta-packaging. If something is missing, it can certainly be upstreamed.

  3) SBCL tests should not be nerfed; furthermore they should likely be integrated into the build process on Hydra, so ever. How/if this can be fixed depends on the upstream project and the tests in question; while many projects do enable tests (by specifying `doCheck = true;` in their `default.nix`), this isn't always easily doable in some cases. I'm afraid I don't know much about the specific tests in question here to comment.

 4) SBCL dynamic dependencies/cffi libraries need to be properly managed in some way. There are a slew of other packages that manage their _own_ subpackages in a similar way; Emacs is one of them, in fact. Another is OCaml or the Haskell package set. In short, we tend to write environment wrappers which properly 'set up' the environment for a specific package.

  For example, when we use GCC and specify a library like `libxml2` in the `buildInputs` of an executable, this actually is translated into a set of paths in which GCC will look for libraries - this way, `#include` directives properly work, as well as flags like `-lxml2`. These paths are actually provided via environment variables - and GCC is actually a shell script that wraps the _real_ GCC in with the proper flags.

  This explains why we have packages like `clang-wrapper` or whatnot. We would probably equally need something like an `sbcl-wrapper` tool, that when invoked will properly set up an environment in which the real SBCL executable will be able to `dlopen()` the right libraries (assuming of course there's some flag/option to control the base directory of where the `dlopen` occurs and where SBCL searches for shared objects in the first place).

  Then, individual SBCL packages would go into their own namespace, such as `nixpkgs.sbclPackages`, where people could select the sub libraries they want. We have quite a few toolchains that follow this exact scenario.

 5) StumpWM and SBCL are outdated it seems, and could do with a working update.

Really though, these are all separate issues in a way, so I would suggest you file them each in a ticket so they can be triaged and more easily tracked by developers.

Having a meta-ticket is fine in general AFAIK (maybe 'overhaul SBCL support' which most of the issues would fall under), although keeping separate issues for the separate subtasks makes it easier to manage them and address individual concerns.

Of course, I'm not going to do this for you, but I'd suggest that it's probably the easiest way to at least have your complaints looked at (as opposed to posting a very long Emacs buffer - the syntax highlighting actually makes it rather painful to read).

> Thanks for the help.

Don't worry about it - although you won't be getting any from me in the future. Although I will certainly return and be sure to call you out on shitty behavior should I see it. After all, what kind of Thought Police™ would I be if I didn't? I'd be letting you down, what with the expectations you set for me!
