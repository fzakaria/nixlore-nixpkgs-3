From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: wrap gst-{launch,inspect,typefind} with GST_PLUGIN_SYSTEM_PATH
Date: Wed, 21 Jan 2015 20:51:46 +0000
Message-ID: <5878.c70919009@nixpkgs.nixlore.dev>
In-Reply-To: <5878@nixpkgs.nixlore.dev>
References: <5878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5878#issuecomment-70919009
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is a global nix issue. Or actually a "nix-env" issue, since nix-env doesn't _automatically_ keep installed packages in sync with the rest of the system. The way I see it, the "nix plugin-package problem" would be gone if nix-env changed its operating mode and worked in lock-step with nixos-rebuild (or something like that).

I personally keep my nix-env manually in sync with /run/current-system/sw/ (more or less), so I don't see what the big (impurity) fuzz is about.

I can see why people dislike the approach in this PR though. I don't _like_ it myself (it's a local/incomplete fix to a global problem), but I like it a lot more than the alternative -- which is broken gst-launch and terrible useability. E.g., a user sees gstreamer is available in nix-env, installs it, runs it and sees it doesn't work.

Btw, gstreamer developers say that the 1.x series is API and ABI stable (reference: http://gstreamer.freedesktop.org/). So even users that never update their user profiles should theoretically not see any breakage due to plugin version differences.

I feel like I should remind people to look at what environment variables we already set globally in NixOS, to make things work: [nixos/modules/programs/environment.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/environment.nix#L41-54). To get some perspective :-)
