From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a "strstr" function to lib/strings.nix
Date: Sun, 11 Feb 2018 21:09:38 +0000
Message-ID: <34859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34859
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs lib is lacking a strstr / find first substring function, i.e., a function which given a string and a substring will return the index of the first match of substring in string (if not found, maybe it should return null?).

Examples:
<pre>
strstr "foo" "aa*fooobar"
=> 3
strstr "foo" "a"
=> null
</pre>

This could be used in combination with builtins.substring to making chopping up strings a lot easier.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34859
