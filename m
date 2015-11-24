From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build rust package with non crates.io dependencies
Date: Tue, 24 Nov 2015 02:01:44 +0000
Message-ID: <11237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11237
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar @cstrahan @wizeman @globin @Havvy @wkennington 

I'm trying to use `buildRustPackage` with non crates.io dependencies without success.
In my `Cargo.toml` there are dependencies that point to repositories, e.g.

``` toml
[dependencies.rusted_cypher]
version = "0.7.1"
git = "git://github.com/livioribeiro/rusted-cypher.git"
branch = "feature/rustc-serialize"
features = ["rustc-serialize"]  
```

This leads to `fatal: Not a git repository (or any of the parent directories): .git` :(
How can I fix this problem?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11237
