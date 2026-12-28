From: "matthieu-db" <matthieu.de+axpo@beule.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: pass environmentFile to account registration service
Date: Mon, 28 Dec 2026 15:17:10 +0000
Message-ID: <608533.patch.4569ac391413@nixpkgs.nixlore.dev>
In-Reply-To: <608533@nixpkgs.nixlore.dev>
References: <608533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608533/commits/4569ac391413eaf551b0d85b6b9c0a73a9b5748a
X-GitHub-Login: matthieu-db
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When registering an account with an ACME CA that needs EAB, lego will run without environment variables that it needs in order to function. It then fails with: `registration: could not complete registration: server requires External Account Binding (EAB)`. Passing it to the setup service fixes that.
---
[nixlore: this commit changes 56580 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/4569ac391413eaf551b0d85b6b9c0a73a9b5748a.patch
