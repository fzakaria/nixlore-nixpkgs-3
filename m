From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] removing lingering dependence on atlas with numpy
Date: Tue, 02 Jun 2015 16:03:44 +0000
Message-ID: <8133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8133
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @domenkozar 

Wah wah. I had changed numpy to depend on `atlasWithLapack`, but still had `atlas` listed as a `propagatedBuildInput`, so it was still being built twice. This fixes that by having the `numpy-scipy-support.nix` expression re-export atlas, so that if in the future atlas gets changed again, there won't be a need to change it in multiple places here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8133
base-commit: 546f8edae64fba772dc10b4155f9d0389bb1099d
