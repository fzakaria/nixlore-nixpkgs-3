From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] darwin-frameworks: remove CF references
Date: Mon, 17 Jun 2019 22:19:38 +0000
Message-ID: <63381.c502872189@nixpkgs.nixlore.dev>
In-Reply-To: <63381@nixpkgs.nixlore.dev>
References: <63381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63381#issuecomment-502872189
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case I'll look into folding cf-private/CoreFoundation, we shouldn't need both and with that there's only one to reference here.

It is probably still useful to keep them separate. Basically we have 3 difference versions of CoreFoundation:

- darwin.apple_sdk.frameworks.CoreFoundation - Apple's official SDK release. This should never be needed directly.
- darwin.CF - Open Source CoreFoundation taken from https://github.com/apple/swift-corelibs-foundation. Included in the stdenv.
- darwin.cf-private - Merging of the two above + setup hook that includes lots of impurities. This is a hack that is necessary because Apple's SDK includes some private or macOS-specific symbols that aren't available in swift core foundation.
