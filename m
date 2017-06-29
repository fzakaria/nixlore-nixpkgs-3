From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs Contributors Guide refers to unquoted variables
Date: Thu, 29 Jun 2017 07:40:02 +0000
Message-ID: <26951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26951
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Nixpkgs Contributors Guide Version 17.03.1437.a2c7482319 refers to $out without double quotes in many locations in example code. (Same for other variables.) However, there is no stated semantics that $out can not ever contain a space. There are two ways to resolve this; one is to document that $out will never be able to contain a space (or any of the other characters that cause word splitting). Another is to fix the examples to say "$out" instead.

Because this is done wrong in the documentation, many packages have also quoted $out incorrectly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26951
