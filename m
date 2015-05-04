From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-headers: Add fixup hook
Date: Mon, 04 May 2015 18:51:39 +0000
Message-ID: <7681.c98811448@nixpkgs.nixlore.dev>
In-Reply-To: <7681@nixpkgs.nixlore.dev>
References: <7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7681#issuecomment-98811448
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still needs support for system headers, having spaces within the macro definition, as well as supporting include_next. The first two things would be easy to do with the current script, but supporting include_next might require some extra thinking on the matter. It seems like include_next is mostly used in system files and really isn't a big deal for a majority of headers. System files being those within clang / gcc.
