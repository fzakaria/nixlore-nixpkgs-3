From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.9.1 -> 5.9.3
Date: Fri, 01 Dec 2017 16:59:15 +0000
Message-ID: <32100.rc154395574@nixpkgs.nixlore.dev>
In-Reply-To: <32100.patch.bd71d3aef7a6@nixpkgs.nixlore.dev>
References: <32100@nixpkgs.nixlore.dev> <32100.patch.bd71d3aef7a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32100#discussion_r154395574
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.9/qtbase.patch b/pkgs/development/libraries/qt-5/5.9/qtbase.patch
> @@ -1001,30 +1028,8 @@ index c92d8fc3f8..6008063bcf 100644
> [...]
> ---- a/src/plugins/bearer/corewlan/qcorewlanengine.mm
> -+++ b/src/plugins/bearer/corewlan/qcorewlanengine.mm
> -@@ -287,7 +287,7 @@ void QScanThread::getUserConfigurations()
> -     QMacAutoReleasePool pool;
> -     userProfiles.clear();
> -
> --    NSArray<NSString *> *wifiInterfaces = [CWWiFiClient interfaceNames];
> -+    NSArray *wifiInterfaces = [CWWiFiClient interfaceNames];

Why did you remove these hunks? That probably explains the darwin failure.
