From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fastlane needs update to work with the Google play store.
Date: Fri, 10 Jan 2020 13:13:27 +0000
Message-ID: <77436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77436
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there is only version 2.128.1 of fastlane available on nixpkgs as well as on NixOS. On nix this is probably mostly useful to publish apps in the Google Play Store (AFAIK you need MacOS to publish on the Apple Store).

Sadly this doesn't work anymore as Google disabled versions 1 and 2 of their Androidpublisher API at the beginning of December 2019.

See the following announcement of Google:
<https://android-developers.googleblog.com/2019/03/changes-to-google-play-developer-api.html>

In fastlane this API is supported/used starting with fastlane version 2.135.0:
<https://github.com/fastlane/fastlane/releases/tag/2.135.0>

So I think the fastlane package needs to get updated in nixpkgs.

Maintainer information:
```yaml
attribute:
- fastlane
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77436
