From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: disable faac by default because it's unfree
Date: Tue, 08 Apr 2014 18:07:30 +0000
Message-ID: <2159.c39881659@nixpkgs.nixlore.dev>
In-Reply-To: <2159@nixpkgs.nixlore.dev>
References: <2159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2159#issuecomment-39881659
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patent issue was discussed with freetype https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38742029. It seems that @edolstra is fine with distributing patented stuff (as the servers are in EU, where SW patents can't apply). Still, I think we should reflect such things somehow in `meta`, because e.g. US users might mind about patents.

For similar reasons, I would tend to remove patented stuff from default dependency trees. I don't know if currently the packages depending on gst-plugins-bad can work well without it -- in that case it might be cleaner to drop the dependency by default, otherwise it makes better sense to have a default version without patent risks.
