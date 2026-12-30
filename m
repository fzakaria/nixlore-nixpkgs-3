From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgdboop: add darwin support
Date: Wed, 30 Dec 2026 08:51:47 +0000
Message-ID: <609245.r6557660653@nixpkgs.nixlore.dev>
In-Reply-To: <609245@nixpkgs.nixlore.dev>
References: <609245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609245#pullrequestreview-6557660653
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built on `aarch64-darwin` and ran the package.

```
$ nix run nixpkgs#nixpkgs-review -- pr 609245
1 package built:
sgdboop

$ lipo -archs $APP/Contents/MacOS/SGDBoop
arm64

$ defaults read $APP/Contents/Info.plist CFBundleURLTypes
CFBundleURLSchemes = ( sgdb );

$ open $APP && tail -2 ~/Library/Logs/sgdboop.log
```

Reviewed-by: naderhaj <naderhaj@users.noreply.github.com>
