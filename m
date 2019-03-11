From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] buildGoModule: building Go binaries in two phases
Date: Mon, 11 Mar 2019 10:21:53 +0000
Message-ID: <57080.r212753397@nixpkgs.nixlore.dev>
In-Reply-To: <57080@nixpkgs.nixlore.dev>
References: <57080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57080#pullrequestreview-212753397
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I agree with the overall design. I just would keep the API of `buildGoModule` a bit more consistent with other builders and therefore easier to learn. So instead of introducing `fetchAttrs` and `buildAttrs` all meta data could be flattened into the derivation itself. For `buildRustPackage` we have an attribute called `cargoSha256`. For `buildGoModule` this could become `vendorSha256`.
