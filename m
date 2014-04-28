From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Let users install fonts to their HOME directory
Date: Mon, 28 Apr 2014 18:18:59 +0000
Message-ID: <2437.c41593939@nixpkgs.nixlore.dev>
In-Reply-To: <2437@nixpkgs.nixlore.dev>
References: <2437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2437#issuecomment-41593939
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, that's because it's set as a default value, so if you set your own, the default is ignored entirely. We should probably set it as a normal value so that it gets merged.

Setting `~/.fonts` in `makeFontsConf` is actually not so great because it's also used by build functions to provide a "pure" fontconfig.
