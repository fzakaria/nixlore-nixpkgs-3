From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Mon, 18 Sep 2023 12:01:06 +0000
Message-ID: <41165.r1630880621@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#pullrequestreview-1630880621
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As much as I appreciate the work put into this, I still don't think patching qemu downstream is the right way forward. Quoting [my original comment from three years ago](https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-690640540):

> Did you try approaching upstream qemu with the problems you're facing? I'm not sure if we do ourselves much of a favor shipping our own custom fork of qemu, and tooling to produce a somewhat ffmpeg-specific intermediate format etc. We certainly can't be the only ones facing this. I'd rather see this somewhere inside or alongside qemu, or spice being fixed to not drop frames (if the underlying architecture allows this).

Please approach upstream to get either this or another reliable way of video recording merged. I don't think this is suitable to ship in nixpkgs only.
