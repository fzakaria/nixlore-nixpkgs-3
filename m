From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Cygwin hooks for stdenvNative and cygwin fixes for various packages
Date: Sat, 14 Feb 2015 10:16:52 +0000
Message-ID: <6101.c74369558@nixpkgs.nixlore.dev>
In-Reply-To: <6101@nixpkgs.nixlore.dev>
References: <6101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6101#issuecomment-74369558
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from the "sed-i" issue, non-cygwin impact seems relatively safe, but it's still a mass rebuild, and it will be better to screen this for larger build regressions before merging to staging.

As for the Travis error, it sounds like an escaping issue unrelated to this. We have `python27Packages."plone.synchronize-1.0.1"`, so there are dots _inside_ the attribute name (which is really ugly). The message seems like the quotation is missed (searching for `plone` attribute).
