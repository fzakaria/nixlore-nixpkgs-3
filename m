From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git 1.9.2 fails to build on darwin
Date: Fri, 11 Apr 2014 15:22:00 +0000
Message-ID: <2206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2206
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After pull request #2195, Git fails to build on darwin with the following:

```
building credential-store.o
    CC credential-store.o
In file included from git-compat-util.h:330:0,
                 from cache.h:4,
                 from credential-store.c:1:
compat/apple-common-crypto.h: In function 'git_CC_EVP_EncodeBlock':
compat/apple-common-crypto.h:32:2: error: unknown type name 'SecTransformRef'
  SecTransformRef encoder;
  ^
compat/apple-common-crypto.h:36:37: error: 'kSecBase64Encoding' undeclared (first use in this function)
  encoder = SecEncodeTransformCreate(kSecBase64Encoding, &err);
                                     ^
compat/apple-common-crypto.h:36:37: note: each undeclared identifier is reported only once for each function it appears in
compat/apple-common-crypto.h:40:36: error: 'kSecTransformInputAttributeName' undeclared (first use in this function)
  SecTransformSetAttribute(encoder, kSecTransformInputAttributeName,
                                    ^
compat/apple-common-crypto.h:44:9: warning: assignment makes pointer from integer without a cast [enabled by default]
  output = SecTransformExecute(encoder, &err);
         ^
compat/apple-common-crypto.h:52:2: warning: passing argument 1 of 'CFRelease' makes pointer from integer without a cast [enabled by default]
  CFRelease(encoder);
  ^
In file included from /System/Library/Frameworks/Security.framework/Headers/SecAsn1Types.h:42:0,
                 from /System/Library/Frameworks/Security.framework/Headers/oidsalg.h:29,
                 from /System/Library/Frameworks/Security.framework/Headers/Security.h:44,
                 from compat/apple-common-crypto.h:14,
                 from git-compat-util.h:330,
                 from cache.h:4,
                 from credential-store.c:1:
/System/Library/Frameworks/CoreFoundation.framework/Headers/CFBase.h:535:6: note: expected 'CFTypeRef' but argument is of type 'int'
 void CFRelease(CFTypeRef cf);
      ^
In file included from git-compat-util.h:330:0,
                 from cache.h:4,
                 from credential-store.c:1:
compat/apple-common-crypto.h: In function 'git_CC_EVP_DecodeBlock':
compat/apple-common-crypto.h:62:2: error: unknown type name 'SecTransformRef'
  SecTransformRef decoder;
  ^
compat/apple-common-crypto.h:66:37: error: 'kSecBase64Encoding' undeclared (first use in this function)
  decoder = SecDecodeTransformCreate(kSecBase64Encoding, &err);
                                     ^
compat/apple-common-crypto.h:70:36: error: 'kSecTransformInputAttributeName' undeclared (first use in this function)
  SecTransformSetAttribute(decoder, kSecTransformInputAttributeName,
                                    ^
compat/apple-common-crypto.h:74:9: warning: assignment makes pointer from integer without a cast [enabled by default]
  output = SecTransformExecute(decoder, &err);
         ^
compat/apple-common-crypto.h:82:2: warning: passing argument 1 of 'CFRelease' makes pointer from integer without a cast [enabled by default]
  CFRelease(decoder);
  ^
In file included from /System/Library/Frameworks/Security.framework/Headers/SecAsn1Types.h:42:0,
                 from /System/Library/Frameworks/Security.framework/Headers/oidsalg.h:29,
                 from /System/Library/Frameworks/Security.framework/Headers/Security.h:44,
                 from compat/apple-common-crypto.h:14,
                 from git-compat-util.h:330,
                 from cache.h:4,
                 from credential-store.c:1:
/System/Library/Frameworks/CoreFoundation.framework/Headers/CFBase.h:535:6: note: expected 'CFTypeRef' but argument is of type 'int'
 void CFRelease(CFTypeRef cf);
      ^
make: *** [credential-store.o] Error 1
builder for `/nix/store/phz7pf65ax9hyzxy0h4b8pv4inwyi83f-git-1.9.2.drv' failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2206
