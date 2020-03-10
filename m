From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option for generators.toINI to allow duplicate keys (in the form of a list)
Date: Tue, 10 Mar 2020 01:01:17 +0000
Message-ID: <82205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82205
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'd like the `generators.toINI` function to accept lists and produce duplicate keys, like so:

```
settings = {
some_key = "b";
another_key = [ "one" "two" "three" ];
};
```
which would yield:
```
some_key=b
another_key=one
another_key=two
another_key=three
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82205
