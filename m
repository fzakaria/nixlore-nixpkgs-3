From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3status-rust: Potentially missing optional dependencies
Date: Tue, 04 Feb 2020 20:04:34 +0000
Message-ID: <79140.c582090509@nixpkgs.nixlore.dev>
In-Reply-To: <79140@nixpkgs.nixlore.dev>
References: <79140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79140#issuecomment-582090509
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@atheriel thanks a lot for filing an issue. I just rechecked the docs and all dependencies are documented, so if there's something to fix, it's on our side IMHO.

First of all, let me try to explain, why I think it's not that simple to use "optional dependencies" with the Nix package manager:

each package is stored in a so-called store-path (https://nixos.org/nixos/nix-pills/nix-store-paths.html) and is completely isolated from "global state" (mostly to achieve higher reproducibility of build products across different machines). This means that e.g. no binary uses shared libraries from `/usr/lib`, instead ELF headers get modified to load those from other store paths (this is just one of many measures for isolation). When a package is "installed" into an environment (e.g. a user environment or system-wide), relevant files are symlinked to another prefix (e.g. `~/.nix-profile`) and that's it.

-> When a package "depends" on something else it isn't globally available (so if the `i3status-rust` package has `sysfs` as (optional) dependency, it doesn't mean that it's globally available).

I thought a bit about how we can solve this, however I'm not sure what's the best solution (thus I'd like to get some feedback from e.g. @dywedir / @globin / @backuitist before I'll file a patch):

* We could create a wrapper using `makeWrapper` that "injects" the dependencies into `$PATH` before `exec`-ing  the `i3status-rs` executable from that wrapper. However I'm not sure if that's a good idea for the following reasons:
  * Most of these dependencies are optional and only needed if you use a certain block (like `sysfsutils` for battery state), so I'm afraid that this will bloat the closure of `i3status-rust` in the longterm.
  * We could make this behavior configurable using e.g. package options, but those lack proper discoverability and a lot of people use `home-manager` now, so I'm not a fan of writing a NixOS-module for that purpose.
* (preferred) We add an entry to the `package notes` in our manual (`doc/builders/packages` in the sourcetree) and explicitly document that dependencies for status-blocks need to be installed into the local or global environment.
