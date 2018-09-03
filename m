From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't propagate passthru which was added by `extendDerivation`
Date: Mon, 03 Sep 2018 11:42:52 +0000
Message-ID: <45933.c418090269@nixpkgs.nixlore.dev>
In-Reply-To: <45933@nixpkgs.nixlore.dev>
References: <45933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45933#issuecomment-418090269
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if `foo.overrideAttrs(old: { passthru = old.passthru // ...; })` would work instead of `extendDerivation`?
