From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Tue, 22 Mar 2022 20:26:16 +0000
Message-ID: <84826.c1075605008@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-1075605008
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that

1.  `buildGoModule` is able to handle both vendored and unvendored Go project source.
2.  The issue regarding the overriding can be workaround by providing `vendorSha256` and related attributes as input attributes.

It is more "overridable" than `buildGoPackage`.

Should packages inside Nixpkgs use `buildGoPackage` by default, Go project developers and users will either have to rewrite the expression to use `buildGoModule`, or run through the *2nix source-to-expression process to re-generate the expression.
