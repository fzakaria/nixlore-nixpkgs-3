From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bundler: 1.17.3 -> 2.1.4
Date: Mon, 02 Mar 2020 21:35:41 +0000
Message-ID: <81442.c593635186@nixpkgs.nixlore.dev>
In-Reply-To: <81442@nixpkgs.nixlore.dev>
References: <81442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81442#issuecomment-593635186
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't used bundlerEnv other than for testing such changes in quite a while, so excuse me if I'm not really up to speed on what's happening in Bundler-land.

I checked that Ruby could find the gems when they are required, and that `gem list` lists them. I don't use Bundler for anything other than its dependency resolution via `bundler lock`, which was also still working as before.

Looking into this a bit more, we might be able to shift to using the `BUNDLE_APP_CONFIG` variable, which seems to avoid having ruby versions in the path at all. That means it'll work in much the same way as the current setup for `ruby.withPackages`, just with that variable in addition to the `GEM_HOME` and probably the wrapping of executables for macos...

I really can't promise I'll have the time or motivation required to migrate this, but at this point I'm not sure we can stick with older Bundler for much longer anyway, and I would much prefer having a simpler setup.
