From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: determine duplicate packages in closure during evaluation
Date: Tue, 02 May 2017 08:45:22 +0000
Message-ID: <25430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25430
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While we try to prevent having multiple versions of Python packages it still sometimes happens we need them. It also occasionally happens that we end up with multiple versions of the same package in one closure, and that is something Python cannot handle.

Currently we check for this after building the package. In most cases we might be able to catch this already during evaluation time, by asserting we do not have any duplicate name parts of Python derivations.

Something like `(map getName (closePropagation buildInputs) ) ++ [ pname_current_package ]` and then checking for duplicates in the list.

Just to be clear, this is done in addition to the current method because this method won't be able to catch all issues.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25430
