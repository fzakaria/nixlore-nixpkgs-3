From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala_0_38, vala_0_40, vala_0_42: add configuration to disable graphviz (to reduce closure size)
Date: Fri, 28 Dec 2018 20:03:15 +0000
Message-ID: <53000.c450418922@nixpkgs.nixlore.dev>
In-Reply-To: <53000@nixpkgs.nixlore.dev>
References: <53000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53000#issuecomment-450418922
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just force-pushed another iteration of this that avoids checking in the patches, and instead fetches the ones used by openembedded-core plus a small additional patch. OpenEmbedded a relatively well-supported project, so I'm pretty confident that we'll continue to have additional patches from them, but if not, the patches are relatively trivial and I'm happy to own forward-porting.

@jtojnar - As for just disabling `valadoc`, it looks like [`libhttpseverywhere` uses it](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libhttpseverywhere/default.nix#L19), so I don't think we can get away with just disabling it right now. I like the approach in this PR because docs will still mostly work - the only thing that changes is that graphs that would have been rendered with Graphviz are instead just not rendered, but everything else functions as intended.
