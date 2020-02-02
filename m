From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fetch source and log hash when hash is missing instead of exploding
Date: Sun, 02 Feb 2020 06:12:17 +0000
Message-ID: <79077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79077
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. It's kind of inconvenient at the moment to write a new package definition without going around collecting hash strings. It would be nice if nixpkgs accepted derivations in which any "fetchXYZ" commands with missing hashes were fetched and the build failed with the explicit hashes that need to be added logged.

You can put in fake values but this seems to lead to some mysterious behavior at least in the case of rust packages. Putting in the hash of a different package in `cargoSha256` for some reason starts fetching and building that package instead of the one for which you've specified the source.

You can't put in an empty hash either to explicitly get the contradiction, because then you get the message:

```
hash 'sha256:' has wrong length for hash type 'sha256'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79077
