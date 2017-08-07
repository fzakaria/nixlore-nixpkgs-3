From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace "Mac OS X" and "OS X" with "macOS"
Date: Mon, 07 Aug 2017 19:29:27 +0000
Message-ID: <27998.rc131743181@nixpkgs.nixlore.dev>
In-Reply-To: <27998.rc131705760@nixpkgs.nixlore.dev>
References: <27998@nixpkgs.nixlore.dev> <27998.rc131705760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27998#discussion_r131743181
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/sdk.nix b/pkgs/development/tools/xcbuild/sdk.nix
> @@ -12,7 +12,7 @@ let
>    };
>  
>    SystemVersion = {
> -    ProductName = "Mac OS X";

```
imac:~ davidak$ cat /System/Library/CoreServices/SystemVersion.plist
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>ProductBuildVersion</key>
	<string>14F2109</string>
	<key>ProductCopyright</key>
	<string>1983-2016 Apple Inc.</string>
	<key>ProductName</key>
	<string>Mac OS X</string>
	<key>ProductUserVisibleVersion</key>
	<string>10.10.5</string>
	<key>ProductVersion</key>
	<string>10.10.5</string>
</dict>
</plist>
```
So @apple itself is inconsistent here and we can leave it as is.
