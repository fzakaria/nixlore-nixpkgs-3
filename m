From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 47.0.2526.106 - > 48.0.2564.97 (security fixes)
Date: Sun, 31 Jan 2016 10:19:15 +0000
Message-ID: <12692.c177457060@nixpkgs.nixlore.dev>
In-Reply-To: <12692@nixpkgs.nixlore.dev>
References: <12692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12692#issuecomment-177457060
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got 64-bit to evaluate

``` diff
diff --git a/pkgs/applications/networking/browsers/chromium/source/sources.nix b/pkgs/applications/networking/browsers/chromium/source/sources.nix
index 1b4a105..b365e60 100644
--- a/pkgs/applications/networking/browsers/chromium/source/sources.nix
+++ b/pkgs/applications/networking/browsers/chromium/source/sources.nix
@@ -3,6 +3,7 @@
   dev = {
     version = "49.0.2623.23";
     sha256 = "09lha9bkx108i612l23iiskrx5c721hn6pnkq0d96p3fykzfwcj4";
+    sha256bin64 = "0zbgjx2k1q7kn5a7sw1l2527xw33ngaffakkfiajfx45lazmp48g";
   };
   beta = {
     version = "49.0.2623.28";
```

But the 32-bit URL gets 404 from all our mirrors anyway.
