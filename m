From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elm 0.19
Date: Thu, 23 Aug 2018 16:50:30 +0000
Message-ID: <45448.c415488461@nixpkgs.nixlore.dev>
In-Reply-To: <45448@nixpkgs.nixlore.dev>
References: <45448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45448#issuecomment-415488461
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poking around some more in the source code, I think what we're missing is a `versions.dat` file in the root of the `.elm` directory.  This is a serialized `PackageRegistry` object, see https://github.com/elm/compiler/blob/master/builder/src/Deps/Cache.hs.  But it seems the code _might_ be robust to failures _updating_ that cache, it just needs to have _some data_ in there.  So maybe we can just drop a "seed" data into nixpkgs for bootstrapping?
