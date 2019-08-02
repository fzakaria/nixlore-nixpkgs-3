From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson es-60W scanner support
Date: Fri, 02 Aug 2019 15:57:43 +0000
Message-ID: <64985.c517754133@nixpkgs.nixlore.dev>
In-Reply-To: <64985@nixpkgs.nixlore.dev>
References: <64985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64985#issuecomment-517754133
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe also try this patch ?
```diff
--- lib/log.cpp	2019-07-08 00:37:23.000000000 +0200
+++ lib/log.cpp.new	2019-08-02 17:56:46.147859752 +0200
@@ -26,8 +26,8 @@
 
 namespace utsushi {
 
-log::priority log::threshold = log::FATAL;
-log::category log::matching  = log::NOTHING;
+log::priority log::threshold = log::DEBUG;
+log::category log::matching  = log::ALL;
 
 template<>
 std::basic_ostream< char >&
 ```
