From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swiftpmHook: pass framework search paths to the linker
Date: Thu, 31 Dec 2026 23:36:37 +0000
Message-ID: <608940.c8268143958@nixpkgs.nixlore.dev>
In-Reply-To: <608940@nixpkgs.nixlore.dev>
References: <608940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608940#issuecomment-8268143958
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode This solves swiftpm case, but what about makeCmakeFindLibs, which has the same issue? I confirmed that find_library(COMMERCE_KIT CommerceKit) fails even with privateFrameworksHook enabled.

I wonder if we want to consider moving privateFrameworksHook earlier instead of delaying makeSwiftPMFindLibs. Something like:

```
postHooks=(enablePrivateFrameworks "${postHooks[@]}")
```

It's not ideal since it relies on hook ordering. Maybe we need a separate hook between env setup and postHooks?
