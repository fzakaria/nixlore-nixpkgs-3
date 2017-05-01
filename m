From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: link to libclang.dylib at absolute path on darwin
Date: Mon, 01 May 2017 15:48:34 +0000
Message-ID: <25309.c298358933@nixpkgs.nixlore.dev>
In-Reply-To: <25309@nixpkgs.nixlore.dev>
References: <25309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25309#issuecomment-298358933
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any strong feelings regarding fixing it here or there. This is where it bit me, but changing the clang derivation is fine by me. I have another PR open to add something to `llvmPackages`, but I don't think that PR will force much of a rebuild. Changing libclang.dylib would do so, afaics, so we could postpone that until something else comes up to bundle them together... though I don't know how we'd avoid losing track of wanting to make this change.
