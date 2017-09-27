From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reconsider exporting LD, AS, STRIP etc. in non-cross builds
Date: Wed, 27 Sep 2017 13:22:50 +0000
Message-ID: <29846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29846
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 3 months of 093cc00cdd9d8cf31ecce5bc1dd3645c460a1b98 being in and roughly 30 variations of unsetting LD, CPP, AS or `LD=$CC` etc. being committed to Nixpkgs as fallout of that commit, it still seems to be causing problems (e.g. https://github.com/NixOS/nixpkgs/pull/29128). So it sounds to me that doing that isn't very safe for all the random build systems out there. Also some of the failures are very obscure, e.g. c24820db93afe3dbffba2d9031c0c496029e363d...

@edolstra @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29846
