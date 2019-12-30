From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Clarify error message of 'assigning to top-level attribute'
Date: Mon, 30 Dec 2019 15:19:10 +0000
Message-ID: <76702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76702
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand correctly, the problem isn't so much that you're assigning to
that top-level attribute, but that the assignment to the attribute (or any
child of the attribute) introduces the 'config' object and prevents 'lifting'
all settings to a generated 'config' object.

###### Motivation for this change

I think this would improve the new-user experience, where you're not yet so
sure where configuration options should go.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76702
base-commit: 8440abe7e6f8f85eca9fd8ad9f8471971202c905
