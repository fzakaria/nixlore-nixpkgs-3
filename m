From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] Disallow references to nativeBuildInputs
Date: Mon, 29 Oct 2018 18:50:25 +0000
Message-ID: <49417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49417
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Someone at NixCon asked why we don't disallow references to GCC by default. I thought that was a good idea but realized it could be generalized to disallowing any native build input from appearing in the outputs. With strictDeps separation of native & non-native inputs, this is pretty straightforward and pretty generalizable.

If your package does need for instance "gcc" in the output (for instance a wrapper around gcc), you just need to also list it in buildInputs & it will no longer be in disallowed references.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49417
base-commit: 86cee9771b9c2da600a9d2eab95422252be46d43
