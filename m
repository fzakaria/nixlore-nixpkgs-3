From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] HTTPD: Check for SSL Cert value before building with SSL support.
Date: Wed, 06 Nov 2013 03:32:15 +0000
Message-ID: <1178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1178
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HTTPD: Ensure user specifies SSL Cert and SSL Key paths when enabling SSL.

I want to fix this error. My NixOS instance had no SSL certs when I enabled SSL and rebuilt.
The build succeeded, but the HTTPD didn't start. The error? Pasted below.

"[error] Server should be SSL-aware but has no certificate configured [Hint: SSLCertificateFile]"

An assertion won't completely prevent this error, but it is helpful.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1178
base-commit: d8b0c942a1ec2101e0b74044aea01c9b281dce03
