From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Deprecate types.loaOf
Date: Thu, 13 Jun 2019 22:35:25 +0000
Message-ID: <63103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix issue #1800.

It turns out this is a lot of work: there are many instances of lists being used instead of sets.
The main culprits are `users.users` and `environment.etc`.
I think I have identified most of them but there are still some, moreover all this changes should be properly tested so I definitely need some help.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63103
base-commit: e11aab83403b665fff34fb3e84b1683773184604
