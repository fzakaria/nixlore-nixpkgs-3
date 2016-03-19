From: "Adjective-Object" <Adjective-Object@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansifilter: add @ 1.15
Date: Sat, 19 Mar 2016 05:40:12 +0000
Message-ID: <14023.c198639763@nixpkgs.nixlore.dev>
In-Reply-To: <14023@nixpkgs.nixlore.dev>
References: <14023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14023#issuecomment-198639763
X-GitHub-Login: Adjective-Object
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the description! That's embarrassing.

I implemented the changes you suggested, apart from the makeFlags change. I encountered a weird error where the package build wouldn't actually produce anything if the make flags were specified with makeFlags instead of through configurePhase.

This method of passing makeFlags is modeled after the [highlight](https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/pkgs/tools/text/highlight/default.nix) package, from the same people who made ansifilter.
