From: "deeky666" <deeky666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix unrecognized "--with-curlwrappers" configure flag on PHP >= 5.5
Date: Tue, 15 Dec 2015 14:26:01 +0000
Message-ID: <11742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11742
X-GitHub-Login: deeky666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure flag `--with-curlwrappers` is not available anymore in PHP core >= 5.5. [The feature has been moved to PECL](http://php.net/manual/en/curl.installation.php).
To avoid having `configure: WARNING: unrecognized options: --with-curlwrappers` during compilation of PHP >= 5.5, this PR restricts its evaluation to PHP 5.4.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11742
base-commit: 83a8e8e4ef535c10e5e1059bcb5a5498e68ecc3c
