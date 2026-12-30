From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/unsynapsed: init
Date: Wed, 30 Dec 2026 18:00:23 +0000
Message-ID: <609488.c8229861004@nixpkgs.nixlore.dev>
In-Reply-To: <609488@nixpkgs.nixlore.dev>
References: <609488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609488#issuecomment-8229861004
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `UnSynapsed --catalog` Razer uses only vendorId `1532` for now, so validating against the value being exactly the default means we could instead hardcode the value.

--- 

I initially thought of using that catalog to write an exhaustive list of udev rules of the devices supported by the current unsynapsed version, but there's ~460 devices and if you compress ranges you get down to 16 rules IIRC, but at the same time it seemed to bloat the user's udev rules and I didn't want to make debugging udev rules any more fun.
