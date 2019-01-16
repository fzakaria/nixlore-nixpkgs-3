From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt511.qtwebengine: fix on darwin
Date: Wed, 16 Jan 2019 23:14:16 +0000
Message-ID: <53848.rc248487457@nixpkgs.nixlore.dev>
In-Reply-To: <53848.rc248446760@nixpkgs.nixlore.dev>
References: <53848@nixpkgs.nixlore.dev> <53848.rc248446760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53848#discussion_r248487457
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.11/qtwebengine-darwin-sdk-10.10.patch b/pkgs/development/libraries/qt-5/5.11/qtwebengine-darwin-sdk-10.10.patch
> @@ -0,0 +1,160 @@
> [...]
> + // found in the LICENSE file.
> +--- a/src/3rdparty/chromium/net/ssl/ssl_platform_key_mac.cc
> ++++ b/src/3rdparty/chromium/net/ssl/ssl_platform_key_mac.cc
> +@@ -48,21 +48,6 @@ namespace net {
> + 
> + namespace {
> + 
> +-// TODO(davidben): Remove this when we switch to building to the 10.13

In short, this disables signing using "Certificate, Key, and Trust Services API" and makes it use CSSM API instead. If you look below, this branch, that I removed, is hidden behind a version check:
```c++
if (base::mac::IsAtLeastOS10_12()) {
  return /* bla using SecKey */;
}

return /* bla using CSSM */;
```

So I only drop an optional execution path.

 There is a nice overview of the API's in http://www.arp.com/medias/13902065.pdf . From their explanation, I understood that CSDA (and CSSM) are more sophisticated API's produced by some open source standard group while "Certificate, Key, and Trust Services API" is what Apple wants us to use. They seem to allude that the latter API is just a wrapper around the former:

> Where possible, you should use one of the following instead of using CDSA directly:
> * The Certificate, Key, and Trust Services API for general encryption, key management, and other tasks.

I suppose, the reason why CSSM is not the preferred API in chromium is because they want to maintain it in a future proof state. My best understanding is that this patch is harmless and we can drop it once 10.12 SDK lands.
