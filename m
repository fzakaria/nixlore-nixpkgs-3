From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.7 -> 1.8
Date: Fri, 10 Nov 2017 05:57:47 +0000
Message-ID: <31392.c343382184@nixpkgs.nixlore.dev>
In-Reply-To: <31392@nixpkgs.nixlore.dev>
References: <31392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31392#issuecomment-343382184
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Autoreconf can run arbitrary programs: in this case, for example, it's `texinfo`. We can't add each and every one into `stdenv`.

This is not fair, successful completion of `./configure` also depends on various programs and libraries.  We just list them as build inputs.

> It isn't the case with cmake, or any other build system generator, though. Why Autotools should be any more special?

That's fair, I agree with this argument against autotools being special.

> `configure.ac` might include constants that are resolved at build time that are different for Nix, for example see https://github.com/NixOS/nixpkgs/pull/31094/commits/a63ce6a40fd7d219e610a9332305d0a3eccccfb8 (and https://github.com/ibus/ibus/blob/master/configure.ac#L434).

This is either a mistake or an abuse: the variables should be filled by `./configure`, not `autoconf`. Autotools are meant to generate a standalone `./configure` that works everywhere, and this one does not.  This is not a reason to run autoreconf for all projects.

> In this case, the pre-generated `./configure` script was rather heavily patched, while it could have been just rebuilt.

Clearly `autoreconfHook` should be enabled where it simplifies our work.

---

> The same way we justify that packages should be built from source rather than patchelf'd.

First of all, we do not justify this often because people submit PRs that build from source, but when we do (e.g. `vagrant`), the first reason is the simplicity of maintenance.  IMHO the most important practical reasons for packaging from source vs packaging from binaries (when upstream does provide binaries) are that:

- it is simpler to maintain (for a lot of reasons: configuration, customization, testing);
- it adds flexibility (we choose and provide the choice of optional features, dependencies, platforms);
- it allows some users to debug, patch, and contribute back.

Now, adding `autoreconfConf` everywhere mostly strengthens the third benefit, but those users should learn about autoreconf anyway. (Moreover, you require that everyone contributing autotools projects to Nixpkgs should know autoreconfHook.)  It has mixed effect on the first benefit, particularly because it is very rare for patches to require autoreconf.  W.r.t. the second point, Debian wiki says that it eases addition of new platforms unsupported by older configure scripts; it is hard to say if this is applicable to us.

We already have a major exception to building from source that is easy to overlook: open source fonts.  The number of people who may want to patch them and would benefit from Nix building from source is tremendously smaller than that of those who patch software, and the process of building from source is harder and is not standardized like autoreconfHook, so that I would consider it much more unreasonable to ask contributors of fonts to do this, but if you were consistent with the policy that everything should be built from source, you would insist on it.

Overall, I still think that it is best not to require autoreconfHook from contributors and to use it in a package only with a specific reason (e.g. because `ibus` configures itself using `autoconf`; not just in case).  Alternatively it seems acceptable when the author of a useful PR also adds an autoreconf hook, or when a PR adds a lot of autoreconf hooks, but it is not very nice to ask the author of the PR to add this hook just in case or for the ideal of building from the utmost source: it conflicts with the ideal of simplicity and doing less, or with using an actual release and helping the upstream improve the release process if it's lacking.
