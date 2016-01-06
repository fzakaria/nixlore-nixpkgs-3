From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eclipseWithPlugins: lazier evaluation
Date: Wed, 06 Jan 2016 21:08:59 +0000
Message-ID: <12189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12189
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the `readFile`/`writeText` functions forces realisation of
the eclipse package at evaluation time. By creating the configuration
file inside the build command we avoid realisation until installation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12189
base-commit: 26f80d7a6fc0e3e8142bb1d09f81f755e51710b8
