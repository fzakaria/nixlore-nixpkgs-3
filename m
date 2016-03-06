From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] [WIP] Banshee
Date: Sun, 06 Mar 2016 18:16:19 +0000
Message-ID: <13717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13717
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This set of patches is an attempt to bring banshee, a musical player, into the nix world.

I managed to compile and run it, so the application window appeared. But many features like playing music and syncing devices didn't work. This was a few weeks ago, now under the current version of nixos-unstable the program fails to run at all. It is the point where I'm out of ideas how to make it work.

According to mono debug information (`MONO_LOG_LEVEL=debug`) there are bunch of missing libraries. Yet at the same time in a debian I get almost the same output. Seems like this messages aren't relevant to the problem. The reason why it fails to create window is also not clear for me. Moreover I do not understand well enough how does mono perform searching and linking the required libraries.
So I'm seeking for some advice on this problem.

PS. I'm not a mono/dotnet expert (and have no experience in this sphere), so many things I did to make this work are probably dirty hacks and can be improved. Any ideas and comments are welcomed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13717
base-commit: 99a27e7137a232117155e1d8f368761559bc2601
