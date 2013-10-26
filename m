From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix .deepOverride on poppler, glib by moving the default derivation into callPackage call
Date: Sat, 26 Oct 2013 12:10:27 +0000
Message-ID: <1115.c27145005@nixpkgs.nixlore.dev>
In-Reply-To: <1115@nixpkgs.nixlore.dev>
References: <1115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1115#issuecomment-27145005
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vcunat: In the current case there was nothing to break because using .override dropped the default derivation in those cases making it impossible to use at all. Those two looked like this:   default // { inherit way1; inherit way 2}; When using override the default // thing was gone.
Documentation? Mmh Overriding is very very very complicated - I'm not sure I understand all details myself. Its because __override and similar things play together. In short it means when compiling firefox you can replace a dependency in all prerequisites. Using applyGlobalOverrides is an alternative. See #1120 to learn about the current use case (force using the same ghostscript for multiple packages).
