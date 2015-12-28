From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Mon, 28 Dec 2015 18:57:29 +0000
Message-ID: <11798.c167628803@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167628803
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's quite a large tree, but the `bootstrap-tools` references are all over the place: `bash`, `bison`, `perl`, etc. I feel like this is related to the `stageFun` definition that sets `dontPatchShebangs=1` to avoid retaining dependencies. The logic there does a path comparison with the `bootstrapTools` derivation to control the patching behavior. That seems super fragile, so I'm not sure how to leverage it to fix other path substitution issues. It seems like hack-upon-hack, but one option might be to use that same check to cripple the `@coreutils@` substitution.
