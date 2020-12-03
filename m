From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Thu, 03 Dec 2020 02:42:25 +0000
Message-ID: <6860.c737625907@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-737625907
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without writing an updated patch for multiple plugin directory support, the upstream's `ALSA_PLUGIN_DIR` can probably be put to use immediately by pointing to symlink farm of plugins. Haven't tried this, but I suspect it (or something similar) would do the trick.

Guix's `search-path` property will automatically create a create a symlink union of the relevant plugins for single-entry search paths.  It's how Chromium extensions and `pass` plugins are discovered, for example.

> They've not responded to news of upstream `ALSA_PLUGIN_DIR`; I do wonder if they'd consider contributing their multi-directory patch or not - especially given that there's now _some_ kind of upstream support.

It's just because we haven't gotten around to update alsa-lib yet, as it missed the latest 'staging' cycle.
