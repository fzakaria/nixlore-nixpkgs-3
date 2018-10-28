From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add generated documentation for library functions
Date: Sun, 28 Oct 2018 10:59:57 +0000
Message-ID: <49275.c433694844@nixpkgs.nixlore.dev>
In-Reply-To: <49275@nixpkgs.nixlore.dev>
References: <49275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49275#issuecomment-433694844
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Eventually we'd like to do that, but as Graham mentioned the `nixdoc` tool currently depends on nightly Rust because one of the dependencies (the Nix parser, in fact) does.

The required features are going to stabilise not too far in the future, at which point we could add it to the automatic manual generation. An alternative approach is removing the use of unstable features from that lib and its dependencies, which @Mic92 has [started doing](https://gitlab.com/jD91mZM2/arenatree/merge_requests/1). 

Either way, for now just checking in the generated files already gets us quite far!
