From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Handbrake build on Darwin by turning off GUI support
Date: Mon, 24 Jun 2019 01:03:22 +0000
Message-ID: <63643.rc296507738@nixpkgs.nixlore.dev>
In-Reply-To: <63643.rc296444393@nixpkgs.nixlore.dev>
References: <63643@nixpkgs.nixlore.dev> <63643.rc296444393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63643#discussion_r296507738
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -14,20 +14,31 @@
> [...]
> +  # Darwin-specific
> +  AudioToolbox ? null,
> +  Foundation ? null,
> +  libobjc ? null,
> +  VideoToolbox ? null,
> +  # GTK. This is not available on Darwin, since libappindicator-gtk3 is not
> +  # supported there.
> +  useGtk ? !stdenv.isDarwin, wrapGAppsHook ? null,

Maybe I did throw the baby out with the bathwater 🙂 Your concerns are totally fair and I apologize for not including more detail in the pull request.

I did try to make the libappindicator-gtk3 dependency optional, but then I faced the problem that Handbrake still had a transitive dependency on systemd (which is not available on macOS). I’m not sure which of Handbrake’s dependencies introduced this transitive dependency but I did find that completely disabling GTK support on macOS took care of the problem. (It’s not clear to me whether Handbrake supports being built without libappindicator-gtk3.)

I *also* could not figure out how to build the native macOS GUI. Removing the `--disable-xcode` flag let the package build but the only file in the resulting derivation was still `HandbrakeCLI`. (In retrospect, I’m not sure what prompted me to add this flag in the first place—the package now seems to build equally well regardless of whether or not it’s specified. But the native GUI is not present in either case.)

My assumption was that most Nix users on macOS would prefer a headless Handbrake, at least compared to the status quo, which was that the package was completely unavailable on macOS. I decided that the best way forward would be to completely disable the GTK portion of the package when building under macOS.

I can think of the following ways to resolve this. (I’m a newer Nix user, though, so it’s completely possible that there’s something I’ve missed or misunderstood!)

1. Remove all Handbrake changes from this PR.
2. Update the PR so that the only change to Handbrake is to add lzma and the Darwin libraries as dependencies. Users on macOS will need to set `useGtk = false` in config.nix in order to install Handbrake.
3. Leave the PR as is. Users on macOS will only be able to install headless Handbrake.
4. Hold the PR until it offers the native Handbrake GUI on macOS.
5. Hold the PR until it offers the GTK GUI on macOS. (Is this possible?)

I’ll leave it to you to decide which resolution would be best.
