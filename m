From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve.mkDerivation: export the correct overrideAttrs
Date: Sat, 19 Dec 2026 18:14:10 +0000
Message-ID: <603305.c7872241393@nixpkgs.nixlore.dev>
In-Reply-To: <603305@nixpkgs.nixlore.dev>
References: <603305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603305#issuecomment-7872241393
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could the overlay to be applied in the second drv be an overrideable attr in the extensible set? You'd have to include it in `excludeDrvArgNames` since a function doesn't serialize, but that way you only need the normal `overrideAttrs` function to override both. You just need to patch it in `transformDrv` to re-call the `transformDrv` function on its result.
