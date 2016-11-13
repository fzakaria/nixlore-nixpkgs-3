From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add custom bluetooth configuration (bluez)
Date: Sun, 13 Nov 2016 14:48:46 +0000
Message-ID: <20377.c260190586@nixpkgs.nixlore.dev>
In-Reply-To: <20377@nixpkgs.nixlore.dev>
References: <20377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20377#issuecomment-260190586
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**If you come here only for pairing your bluetooth headset:** I only needed the options to pair a pair of `Bose QuietComfort 35`, afterwards it seems like the options are not needed anymore.  

So if somebody comes here from google, checkout `nixpkgs` locally, add the file manually in the build of `bluez`, build via `nixos-rebuild switch -I /path/to/nixpkgs`.  Then pair your headphone and afterwards you can switch back to your normal system config.

---

It seems like `bluetoothd` has no easy way to specify a config file via commandline other than baking it it into the build of `bluez` which is not really a good thing.

What is a good workaround to make it possible to configure a package that requires the info during build time? I don't want to compile `bluez` and all that depend on it each time I change the config.

Perhaps @ierton has an idea?
