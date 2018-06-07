From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Thu, 07 Jun 2018 19:52:31 +0000
Message-ID: <39580.c395543999@nixpkgs.nixlore.dev>
In-Reply-To: <39580@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#issuecomment-395543999
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, most packages have one configuration. There are exceptions, but usually if a package builds and runs on hydra, we know it's put together correctly. How are we going to approach testing changes if there's an explosion of configuration options?

Most likely with some sort of profiles. This is basically what we do with cross now: there are tons of possible config system options, but we just provide a couple of "examples" in https://github.com/NixOS/nixpkgs/blob/master/lib/systems/examples.nix.

I would like to get something like that and a release-options.nix file that build a few combinations of configuration (along with the defaults of course). Some possible ones:

- headlessLinux - all X11 and stuff disabled
- freeDarwin - all proprietary Apple SDK removed
- waylandLinux - Linux built with Wayland APIs
- staticLinux - everything statically compiled
- staticDarwin - everything statically compiled
- slnosLinux - Linux without Systemd or Pulseaudio

Note that lots of packages are going to be the same between these profiles & not a ton of rebuilding will be needed. I'm hoping with time we can get better at structuring dependencies so there's a lot of shared infrastructure between them (this will improve other things as well). These examples don't all have to be built by Hydra yet.
