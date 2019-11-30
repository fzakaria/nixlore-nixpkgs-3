From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.nocrypto: Fixed crashes caused by build nondeterminism
Date: Sat, 30 Nov 2019 08:33:49 +0000
Message-ID: <74689.c559926911@nixpkgs.nixlore.dev>
In-Reply-To: <74689@nixpkgs.nixlore.dev>
References: <74689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74689#issuecomment-559926911
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify the issue (I don’t have access to the build log): the problem arises if you compile “nocrypto” on a machine that has AES-NI and use the result on a machine that do not have these instructions. This patch always disable the use of AES-NI instructions to be more portable.
