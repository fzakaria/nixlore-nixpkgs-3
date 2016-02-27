From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootstrap: enable https for bootstrap curl using wolfssl
Date: Sat, 27 Feb 2016 10:41:06 +0000
Message-ID: <11287.c189617285@nixpkgs.nixlore.dev>
In-Reply-To: <11287@nixpkgs.nixlore.dev>
References: <11287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11287#issuecomment-189617285
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- cross: I think we can leave cross-compiling bootstrap without https support for now. The duplication might be good to reduce, but let this PR not depend on that. WKennington has stopped contributing here and rolls his own fork; I don't expect him to react much anymore :-(
- SSLv3: we only do it for fetchurl which already knows the hashes of the results, and it's only for a few packages used during bootstrapping, so I think such details don't matter at all.
