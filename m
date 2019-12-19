From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Thu, 19 Dec 2019 21:25:59 +0000
Message-ID: <76063.r334925437@nixpkgs.nixlore.dev>
In-Reply-To: <76063@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#pullrequestreview-334925437
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Haven't tested it yet (I don't use `xautolock` anymore since I switched to Wayland a while ago), but may be able to do this next week unless somebody is faster. Apart from the two, minor comments, some additional thoughts about this:

* I'd recommend to add an entry to the release-notes (those can be found in `nixos/doc/manual/release-notes/rl-2003.xml`) to encourage users to switch.
* This module needs to be included by adding it to `nixos/modules/module-list.nix`.
* There's a fairly simple test for `xautolock`. Could you please adapt this one for `xidlehook`?
* I don't think that we want to have the drop-in options forever. I haven't found a simple way to mark options as deprecated, but I'd mark those as deprecated (at least by noting this in the description).
