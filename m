From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabreeze: udev rules not installed
Date: Wed, 11 Mar 2020 16:21:28 +0000
Message-ID: <82303.c597730247@nixpkgs.nixlore.dev>
In-Reply-To: <82303@nixpkgs.nixlore.dev>
References: <82303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82303#issuecomment-597730247
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (is there a policy for separate `udev` outputs, or udev rules in general? Or is it just "whatever works with existing code"?)

I think we try to avoid custom outputs like this. (Although I see this being used in "moolticute" as well). Mostly because it can be confusing why you're not getting the udev rules by default.

In this case especially, udev is not really that big of a file, and doesn't pull in any big dependencies.
