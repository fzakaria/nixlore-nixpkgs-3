From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Avoid using multiple KDE4 kdelibs versions at the same time.
Date: Thu, 19 Mar 2015 22:33:13 +0000
Message-ID: <6904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6904
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/6883 for a detailed explanation of the problem with kdelibs. This PR implements the second approach suggested there. I've confirmed that a bunch of KDE4 software that I use run fine (including KDevelop, Konversation, and Akregator from kdeApps.kdepim). In the latter, there is no more problem with widget styles.

I think that the next step would be to manually move some KDE4 software from kdeApps by updating it in the kde4 expressions. This makes sense to me since it's still the same software just released differently. I see that it's a pain to maintain, but hopefully we won't see much KDE4 updates anyway.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6904
base-commit: 14fc74054ba3861b7f14ad7e26011ba9fbe5cee3
