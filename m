From: "jahkeup" <jahkeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Thu, 03 Dec 2020 00:59:53 +0000
Message-ID: <6860.c737590032@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-737590032
X-GitHub-Login: jahkeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thoughts on how to best take advantage of the new feature?

Without writing an updated patch for multiple plugin directory support, the upstream's `ALSA_PLUGIN_DIR` can probably be put to use immediately by pointing to symlink farm of plugins. Haven't tried this, but I suspect it (or something similar) would do the trick.

The linked GUIX thread included review of a patch for multiple plugin directory support. It looked promising but its growing stale with outstanding feedback.

They've not responded to news of upstream `ALSA_PLUGIN_DIR`; I do wonder if they'd consider contributing their multi-directory patch or not - especially given that there's now *some* kind of upstream support.
