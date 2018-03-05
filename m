From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: 2017.11 -> 2018.03, cross fixes, Rock64 support
Date: Mon, 05 Mar 2018 22:58:36 +0000
Message-ID: <36232.c370598212@nixpkgs.nixlore.dev>
In-Reply-To: <36232@nixpkgs.nixlore.dev>
References: <36232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36232#issuecomment-370598212
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to `removeAttrs` all the defined arguments to `buildUBoot`. I had already done that for `extraMeta`, because it caused the build to fail since it is an attrset. `targetPlatforms` will have the same problem once #34444 is merged (see [here](/NixOS/nixpkgs/pull/34444/commits/992b37d2c7fa5674bd40483a643d309876fafd81)), so I felt I might as well exclude all the unneeded attributes. Does this seem good to you?
