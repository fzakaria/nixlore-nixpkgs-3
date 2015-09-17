From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urjtag: path fixes, more useflags, and enabled features
Date: Thu, 17 Sep 2015 18:35:10 +0000
Message-ID: <9742.c141180855@nixpkgs.nixlore.dev>
In-Reply-To: <9742@nixpkgs.nixlore.dev>
References: <9742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9742#issuecomment-141180855
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You put `null` or packages into `*Support` bindings, but then you use them as booleans. That doesn't throw an error in the default setting (because you force the parameters to booleans from outside), but it won't always work as expected.
