From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Digikam 5.4.0 can't thumbnail/play videos
Date: Tue, 28 Mar 2017 22:28:11 +0000
Message-ID: <24426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24426
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Following https://bugs.kde.org/show_bug.cgi?id=366387 it seems that QtAv is required for Digikam to thumbnail/play videos. Unfortunately, https://github.com/wang-bin/QtAV isn't yet packaged.

### Steps to reproduce
Add a video to an album and view it with digikam. You'll get something like this:

digikam.dimg: "/z/media/Event|Ägyptenreise Feb 2014-2/GOPR3239.MP4"  : QIMAGE file identified
digikam.dimg.qimage: Can not load " "/z/media/Event|Ägyptenreise Feb 2014-2/GOPR3239.MP4" " using DImg::QImageLoader!
digikam.general: mimetype =  ""  ext =  "MP4"
digikam.general: Cannot create thumbnail for  "/z/media/Event|Ägyptenreise Feb 2014-2/GOPR3239.MP4"
digikam.general: Thumbnail is null for  "/z/media/Event|Ägyptenreise Feb 2014-2/GOPR3239.MP4"
digikam.metaengine: Cannot load metadata from file   (Error # 11 :  /z/media/Event|Ägyptenreise Feb 2014-2/GOPR3240.MP4: The file contains data of an unknown image type

## Technical details

* System: 17.03beta773.38b2e27 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03beta773.38b2e27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24426
