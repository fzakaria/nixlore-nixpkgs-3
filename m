From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tilda: ensure wrapped executable is named "tilda"
Date: Wed, 26 Aug 2015 08:15:41 +0000
Message-ID: <9452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9452
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the executable name ended up as `.tilda-wrapped`, which messes up the lock code in https://github.com/lanoxx/tilda/blob/f1e6ec9b5da3d631664256a28addeb888c9f05ae/src/tilda.c#L233
because it looks for processes named "tilda".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9452
base-commit: 65335c1a58daec63b3451b7a65d24b8faade9059
