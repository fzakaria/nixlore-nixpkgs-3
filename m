From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eddie: eddie-ui cannot elevate: "client not in elevated directory"
Date: Tue, 29 Dec 2026 18:45:39 +0000
Message-ID: <607187.c8196112978@nixpkgs.nixlore.dev>
In-Reply-To: <607187@nixpkgs.nixlore.dev>
References: <607187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607187#issuecomment-8196112978
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the elevation helper checked the client path against its own executable path, and most likely both were that mono binary. In 2.27.3, the path is checked against `GetClientDir`, which doesn't return the same path causing this issue.

https://github.com/AirVPN/Eddie/commit/e821a82258582e211f14ed2d32f5909e9746f5d6#diff-dfc2e669d434c6fac1a97fd16dec4a6cbcb04cf87a6da3da6f50a078318c9fafL854-R854

Frankly this might be a valid security issue: previously any arbitrary program using the same mono interpreter could pass itself for a valid client of the elevation helper.
