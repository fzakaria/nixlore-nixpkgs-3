From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openldap: fix build on darwin
Date: Mon, 01 Sep 2014 04:19:55 +0000
Message-ID: <3917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3917
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have changed `openldap` so that it uses `clangStdenv` when building on darwin – this fixes issues I'm having on OS X 10.10, but I haven't been able to test it on OS X 10.9.

If merged, this shouldn't break anything, but it would be awesome if someone could test on 10.9. Otherwise, I will try to get a 10.9 machine up and running and test on that. There are plenty of other packages that seem to need the same fix, so I am hesitant to push forward without this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3917
base-commit: d9b13c1eb1b6834461c43f378c0b9ba9318c0225
