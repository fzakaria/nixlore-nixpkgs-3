From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] encrypted-devices service: Fix keyed mount, clarify descriptions.
Date: Mon, 21 Sep 2015 19:47:51 +0000
Message-ID: <9982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9982
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not enough arguments were supplied to cryptsetup when a key-file was
specified. Also don't try to unlock keyedEncDevs with a password.

@oxij Making encrypted.label unique as cryptsetup only works with unique
mappings, this was the old behaviour before commit
6eadb16022b6e52f3cdb2167aaa7b82e221bfc1a, is my reasoning wrong?

@edwtjo I am fixing it to how I think should work but you should have a look at
it too as you are the original author.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9982
base-commit: 0be672ced1e0e2af6ec14a0755ba6de3d19d7e21
