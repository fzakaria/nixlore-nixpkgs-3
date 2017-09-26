From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Tue, 26 Sep 2017 05:04:43 +0000
Message-ID: <9682.c332087332@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-332087332
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't completely understand why this issue is closed.

### All I see are workarounds.

To summarize what I have read here (correct me if I am wrong)

@mayhewluke described some real drawbacks of how derivations are currently implemented:

* Derivations *cannot* use a specific version of a package.
* Derivations are limited to a *very small* subset of real versions for dependencies.

@peti brought up some concerns as reasons for the current behavior:

* We don't want Nix to even try to build every version of every package ever.

and some workarounds:

* Packages (hopefully) have a name for every version you *need*.
* Extra packages are made with the naming convention `name_1_2_3`
* You can specify a specific *channel* for nix to get packages from, and hopefully that means you can find a channel that has the version you need.

I still have some serious issues with this.

* There is *still* no way to get a package version that isn't in a nix channel.
    * this may be OK for a user, but it's not OK for development.
* The whole thing is just *messy*. Instead of one package name with several versions, we now have several package names with one version each.
* It isn't obvious how to write a derivation that depends on the version you need.
* You can't write a derivation that depends on a version that isn't in a channel.

### My proposed solution
Here are my thoughts about how Nix *should* deal with package versions. Please tell me your thoughts. How hard would this really be to implement? Can we make a branch of nixpkgs, and make these changes?

#### Let a derivation specify a range of versions for each dependency.
* This ***does not*** mean Nix has to build all available versions!
* This ***does not*** mean Nix has to make every version available!
    * If the version I want is not defined, I can just write a new expression that provides it for me.

#### Different versions are provided by different derivations.
As far as I know, this is already true. The only difference would be that the names are *always* the same. If you tell nix to install a package, it should just grab the latest version that channel has. If you want a specific version, specify (that's the part you can't do currently).

### **TL;DR** The versions are there! Use them!
Most, if not all derivations specify a version string, and append it to the name.
Let's just stop appending the version to the name, and treat it like the discrete data point it is.
