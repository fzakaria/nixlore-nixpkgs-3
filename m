From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] error message honores nested dots in attribute path elements
Date: Tue, 17 Apr 2018 11:29:29 +0000
Message-ID: <39060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39060
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while using submodules we encountered that if the value is used but was not assigned
one would see this incorrect error message:

  error: The option `nixcloud.TLS.certs.example.com.mode' is used but not defined.

this patch fixes it to:

  error: The option `nixcloud.TLS.certs."example.com".mode' is used but not defined.

**please also backport to 18.03**

# note

i've checked this patch locally, see the error message. if wanted i can prepare a minimal example how to reproduce.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39060
base-commit: 622745c3bf79054f99eb8b8a835f9a542fbc36b3
