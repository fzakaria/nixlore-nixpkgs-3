From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postfix: add relayPort option.
Date: Tue, 17 Oct 2017 18:27:44 +0000
Message-ID: <30520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30520
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that because Nixpkgs uses the `[relayhost]` Postconf syntax for specifying relay hosts (with brackets `[]`), it is not legal syntax to include the port as part of the `relayHost` option string.

For example, `mail.example.org:587` is legal syntax, but `[mail.example.org:587]` is not; it must be written as `[mail.example.org]:587`, hence the need for this additional option.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30520
base-commit: 69607d76626ae006aee19433247d77870565f27e
