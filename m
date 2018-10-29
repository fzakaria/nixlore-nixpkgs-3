From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: patch missing udev option
Date: Mon, 29 Oct 2018 00:02:31 +0000
Message-ID: <49367.c433754960@nixpkgs.nixlore.dev>
In-Reply-To: <49367@nixpkgs.nixlore.dev>
References: <49367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49367#issuecomment-433754960
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I actually also need `MODE="0666"` on that rule to get my steam controller to work. Otherwise /dev/uinput is only accessible to root. Not sure how it worked previously though, kinda odd.

For reference, this is all I need to get my steam controller working correctly in all cases (I know of): https://github.com/Infinisil/system/blob/dadd7a397739a2f18fdc49478efe0f17cb4bc7e0/config/new-modules/gaming.nix#L11-L15
