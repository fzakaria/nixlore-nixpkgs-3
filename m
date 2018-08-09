From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa: reduce rebuild impact [plan]
Date: Thu, 09 Aug 2018 18:51:24 +0000
Message-ID: <44831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44831
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the rebuild impact is only due to libGL stubs pulling headers from the mesa build (I think), but upgrading the headers shouldn't be needed on every driver minor bump, as the API should be portable even to other libGL implementations, etc.

Plan: use headers from a fixed version, so that `mesa(_drivers)` can be changed much easier.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44831
