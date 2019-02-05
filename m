From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: blank UI
Date: Tue, 05 Feb 2019 11:21:07 +0000
Message-ID: <47608.c460602098@nixpkgs.nixlore.dev>
In-Reply-To: <47608@nixpkgs.nixlore.dev>
References: <47608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47608#issuecomment-460602098
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst basically, backported #54969 into my 18.09 checkout (or in that case, another variant provided by zoom's support logging much more), then switching my system to it.

Simply running from `result/bin/zoom-os` led the same segfault. But this error is something most likely fixed by setting `QT_PLUGIN_PATH` in a wrapper, using the wrapper provided by #54525  or merging #44047, which fixes this inside qt (preferred by me ;-) )

I was more interested in why the UI isn't blank anymore with zoom-us on unstable. My current guess was differing qt versions, was assuming you did dig a bit deeper ;-)
