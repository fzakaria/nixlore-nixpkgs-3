From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Sat, 28 Jul 2018 19:23:02 +0000
Message-ID: <44181.c408629680@nixpkgs.nixlore.dev>
In-Reply-To: <44181@nixpkgs.nixlore.dev>
References: <44181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44181#issuecomment-408629680
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xcode_locator is still an issue though, right? The Hydra machines definitely don't have Xcode installed. I feel like that should be the focus - everything else is basically the same between linux & darwin. IIRC enableNixHacks will make sure NIX_LDFLAGS & NIX_CFLAGS_COMPILE are available. We might just need to make that default to true on Darwin or maybe even Linux as well for consistency. It might be better to try to upstream that match and make it conditional on some flag.

The xcode_locator.m thing is something that might be worth trying to convince Bazel maintainers is a VERY bad idea. They use ```LSCopyApplicationURLsForBundleIdentifier``` to find XCode.app locations which is both a very ugly hack and unfortunately does not respect sandboxing. Apple even provides ```xcode-select -p``` for the very purpose of locating XCode! This is something they should be using - not some obscure API that breaks sandboxing. I suspect they have some reasons for using it but they definitely need to make it possible to fallback to something for users that don't want to install XCode.
