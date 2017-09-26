From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 06:52:01 +0000
Message-ID: <9682.c332103532@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332103532
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I might be misunderstanding or missing the point here (sorry), but what's the point of a range if it always returns the greatest version number?

If I am writing a derivation, I am probably not explicitly choosing a channel to build it against. Since different channels will provide different versions, I just want whatever is both compatible with my derivation, and available in that channel. Hence, pattern matching.

> What do you mean package's files?

In Debian, ArchLinux, etc, libraries are put in *the same* standard path. If `libstdc` has more than one version installed, there is a naming conflict. This is worked around by having `libstdc.so.1`.

In Nix, every derivation is installed into its own folder in `/nix/store`, so there is *never* a naming conflict. You can have several versions of a package installed to the same path *and name*, since it really isn't the same path.

Since we don't use version numbers in derivations, we now have several packages providing the same library with a different version, but instead of having the same name, they are renamed `package-name_1_2_9`.

We have moved file name conflicts to package name conflicts. We aren't taking advantage of the functional nature of Nix. Avoiding name conflicts is a *core feature*. We brag about it on the front page! But it isn't real.
