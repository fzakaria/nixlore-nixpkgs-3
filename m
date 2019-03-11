From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] buildGoModule: building Go binaries in two phases
Date: Mon, 11 Mar 2019 15:12:01 +0000
Message-ID: <57080.c471580154@nixpkgs.nixlore.dev>
In-Reply-To: <57080@nixpkgs.nixlore.dev>
References: <57080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57080#issuecomment-471580154
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with the overall design. I just would keep the API of `buildGoModule` a bit more consistent with other builders and therefore easier to learn. So instead of introducing `fetchAttrs` and `buildAttrs` all meta data could be flattened into the derivation itself. For `buildRustPackage` we have an attribute called `cargoSha256`. For `buildGoModule` this could become `vendorSha256`.

SGTM, thank you for the review! I'm working on flattening the attributes now.

I'm also aware that the build is failing, I was tired last night and had to push as-is so I can continue from my travel laptop this morning :)
