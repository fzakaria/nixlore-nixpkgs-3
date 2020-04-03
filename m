From: "akirakyle" <akirakyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: add an aarch64 channel
Date: Fri, 03 Apr 2020 17:01:36 +0000
Message-ID: <83049.c608552929@nixpkgs.nixlore.dev>
In-Reply-To: <83049@nixpkgs.nixlore.dev>
References: <83049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83049#issuecomment-608552929
X-GitHub-Login: akirakyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that since the only aarch64 builds whose test have to succeed before a channel update are the iso_minimal and sd_image which only depend on the bare minimum of tools you need for system. This leaves an aarch64 user always playing a game of roulette when doing a channel update.

Firefox is more of an example which prompted this issue than the issue itself (also [mozilla doesn't build a linux aarch64 firefox](https://developer.mozilla.org/en-US/docs/Mozilla/Supported_build_configurations) so there is [no aarch64 firefox-bin](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox-bin/default.nix#L60)).

I see two solutions for aarch64 users to have an experience consistent what that on x86_64. Either a new set of channels for aarch64 users which mirror those for x86_64 or adding the aarch64 counterparts to the tests that must succeed before a channel moves forward. I think the latter probably makes life more difficult for x86_64 users as aarch64 builds often take longer and can hold up channel releases.

Thanks for pointing me to the `hydra-check` tool. That might make life much easier in the meantime where I have to pin packages manually to their last successful build on hydra.
