From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.2.1 -> 2.2.2
Date: Sun, 25 Feb 2018 10:49:12 +0000
Message-ID: <35523.c368299589@nixpkgs.nixlore.dev>
In-Reply-To: <35523@nixpkgs.nixlore.dev>
References: <35523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35523#issuecomment-368299589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35523&attempt_id=c6653ccb-222e-4f3b-9fa1-a7e42b7fbaf2)

Partial log (click to expand)
```
../JavaScriptCore/wtf/PassRefPtr.h:59:13:   required from 'void WTF::derefIfNotNull(T*) [with T = WebCore::Frame]'
../JavaScriptCore/wtf/RefPtr.h:58:49:   required from 'WTF::RefPtr<T>::~RefPtr() [with T = WebCore::Frame]'
page/FrameTree.h:37:29:   required from here
../JavaScriptCore/wtf/RefCounted.h:141:13: warning: deleting object of polymorphic class type 'WebCore::Frame' which has non-virtual destructor might cause undefined behavior [-Wdelete-non-virtual-dtor]
             delete static_cast<T*>(this);
             ^~~~~~
building of '/nix/store/2cppdmviczszzy7z22c3rsmhwkydfdky-qt-4.8.7.drv' timed out after 3200 seconds
cannot build derivation '/nix/store/s3z2n2rr867ca65szxabk00yphy8qsbl-suil-qt4-0.10.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lwql416m2qgq5advncvpn8xzrflm140h-audacity-2.2.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lwql416m2qgq5advncvpn8xzrflm140h-audacity-2.2.2.drv' failed
```
