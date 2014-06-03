From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running nix on OS X 10.10 (Yosemite)
Date: Tue, 03 Jun 2014 05:57:41 +0000
Message-ID: <2812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2812
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where to put this documentation, but I was having trouble building things on the new OS X 10.10 developer preview. I was able to solve this by running the following:

``` sh
sudo ln -s /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MACOSX10.9.sdk/usr/include /usr/include
sudo ln -s /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MACOSX10.9.sdk/usr/lib/crt1.* /usr/lib/
```

Just thought I'd share this in case anyone else was having problems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2812
