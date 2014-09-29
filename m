From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bash: Remove initialization of exported functions.
Date: Mon, 29 Sep 2014 09:38:31 +0000
Message-ID: <4316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4316
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why fixing a parser of some feature when the actual feature is rarely used, not POSIX shell compliant and can be even implemented selectively in shell scripts that need it?

IMHO, it's the only sane fix for this vulnerability, because even if the parser is someday "fixed enough" so that most cases are _believed_ to be non-exploitable, the feature itself still allows things such as:

``` sh
env echo='() { printf "vulnerable\n"; }' bash -c "echo not vulnerable"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4316
base-commit: b36095578cd4b12c976c95c18610ddb7d38dcf28
