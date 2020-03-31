From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.wolframclient: init at 1.1.2
Date: Tue, 31 Mar 2020 21:04:16 +0000
Message-ID: <83892.c606874436@nixpkgs.nixlore.dev>
In-Reply-To: <83892@nixpkgs.nixlore.dev>
References: <83892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83892#issuecomment-606874436
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm that makes sense but that would make this package depend unconditionally on `mathematica` which is unfree and requires a license. This isn't right if you ask me since it is possible to use this package with a "cloud" session - which requires a different license, see https://reference.wolfram.com/language/WolframClientForPython/docpages/basic_usages.html#wolfram-cloud-interactions 

Unless @jonringer you think we can use `${mathematica}/kernel` or what ever without referencing it.
