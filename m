From: "nghamilton" <nghamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv's `run-test-emulator` breaks when using Google APIs
Date: Tue, 05 Mar 2019 04:33:21 +0000
Message-ID: <56866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56866
X-GitHub-Login: nghamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Tag/ABIs : no ABIs` errors are given when attempting to use the `run-test-emulator` on a system image with Google APIs. It appears that the system images installed by `androidenv` are considered to be "broken" by the SDK manager. (The broken status can be seen by running the `android-sdk` tool).

I've dug a bit deeper, and it seems that the Android SDK Manager (25.2.5) slightly modifies the system image after it has downloaded the system image zip file. Specifically it seems to change the `sources.properties` file in the system image directory (e.g android-25/google_apis/armeabi-v7a/source.properties)

These lines are removed:

``
Addon.VendorId=google
Addon.VendorDisplay=Google Inc.
``

and extra package licensing agreement fields are inserted into source.properties (`Pkg.License`, `Pkg.LicenseRef` and `Pkg.SourceUrl`)

This problem seems specific to the Google API images only. I encountered the issue using using  `platformVersion = "25"`and `systemImageType = "google_apis"`, but it seems earlier platform versions are also affected. I found that by removing the `Addon.VendorId` and `Addon.VendorId` fields, the system image is no longer considered broken and the `run-test-emulator` works.

@svanderburg ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56866
