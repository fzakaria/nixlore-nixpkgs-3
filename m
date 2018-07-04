From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SecurityTool runtime dependencies are bloated
Date: Wed, 04 Jul 2018 17:32:15 +0000
Message-ID: <42836.c402531719@nixpkgs.nixlore.dev>
In-Reply-To: <42836@nixpkgs.nixlore.dev>
References: <42836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42836#issuecomment-402531719
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ grep -Ra /nix/store/kmfa1i8rim3big8br77jcn3lfzf8b18w-MacOS_SDK-10.10 /nix/store/rwlxz28q0khj5n73byskxi294g1qikav-libsecurity_keychain-osx-10.7.5
/nix/store/rwlxz28q0khj5n73byskxi294g1qikav-libsecurity_keychain-osx-10.7.5/include/security_keychain/KCEventNotifier.h:#include </nix/store/kmfa1i8rim3big8br77jcn3lfzf8b18w-MacOS_SDK-10.10/Library/Frameworks/CoreFoundation.framework/Versions/A/Headers/CFNotificationCenter.h>
/nix/store/rwlxz28q0khj5n73byskxi294g1qikav-libsecurity_keychain-osx-10.7.5/include/security_keychain/KCExceptions.h:#include "/nix/store/kmfa1i8rim3big8br77jcn3lfzf8b18w-MacOS_SDK-10.10/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/CarbonCore.framework/Versions/A/Headers/MacErrors.h"
/nix/store/rwlxz28q0khj5n73byskxi294g1qikav-libsecurity_keychain-osx-10.7.5/include/security_keychain/KCUtilities.h:#include "/nix/store/kmfa1i8rim3big8br77jcn3lfzf8b18w-MacOS_SDK-10.10/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/CarbonCore.framework/Versions/A/Headers/MacErrors.h"
/nix/store/rwlxz28q0khj5n73byskxi294g1qikav-libsecurity_keychain-osx-10.7.5/include/security_keychain/TrustSettingsUtils.h:#include "/nix/store/kmfa1i8rim3big8br77jcn3lfzf8b18w-MacOS_SDK-10.10/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/CarbonCore.framework/Versions/A/Headers/MacErrors.h"

$ grep -Ra /nix/store/kmfa1i8rim3big8br77jcn3lfzf8b18w-MacOS_SDK-10.10 /nix/store/zcmv570h18nvcawmnj0572svzb4gwy2g-libsecurity_pkcs12-osx-10.7.5
/nix/store/zcmv570h18nvcawmnj0572svzb4gwy2g-libsecurity_pkcs12-osx-10.7.5/include/security_pkcs12/pkcs12Utils.h:#include "/nix/store/kmfa1i8rim3big8br77jcn3lfzf8b18w-MacOS_SDK-10.10/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/CarbonCore.framework/Versions/A/Headers/MacErrors.h"
```
