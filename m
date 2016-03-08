From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should make-wrapper.sh reset the extraFlagsArray?
Date: Tue, 08 Mar 2016 22:16:47 +0000
Message-ID: <2537.c193992731@nixpkgs.nixlore.dev>
In-Reply-To: <2537@nixpkgs.nixlore.dev>
References: <2537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2537#issuecomment-193992731
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's still there, and in fact it doesn't seem to be used in nixpkgs: https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=extraFlagsArray (verified with grep -r as well)

The only use of the same name is [in builder.sh](https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/pkgs/development/tools/misc/automake/builder.sh#L12-L28) which initializes it itself doesn't use make-wrapper.sh, and in simutrans where it seems to be a copy/paste.

So I propose we simply remove it from make-wrapper and simutrans. @vcunat @Profpatsch thoughts?
