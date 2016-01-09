From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] w3m: fetch source from actively maintained debian repo
Date: Sat, 09 Jan 2016 04:15:33 +0000
Message-ID: <12259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12259
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official repository has last been updated in 2013, meanwhile there are a lot of issues like non-existant certificate verification. The debian repository is actively maintained and already includes most of our custom patches, so we use it instead.

closes #12257

Can someone verify that the graphicsSupport/x11Support options work? Initially I was getting some build failures due to imlib not being found, so I looked into the configure script and it now seems to autoconfigure these with pkg-config. I'm not entirely sure tho and don't know how to test that properly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12259
base-commit: 022a05b07b24ec4c2795e3972a4f7e6d248d99b2
