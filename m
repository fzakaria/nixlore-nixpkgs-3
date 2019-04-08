From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running tests with buildRustCrate
Date: Mon, 08 Apr 2019 12:36:55 +0000
Message-ID: <59177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59177
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`buildRustCrate` can be used to build binary, library and procmacro crates but I think tests are not yet supported. (I'd be happy if I am wrong!)

I think having separate build tooling for running tests is not optimal:

* I'd like to test the same binaries that I deploy to production.
* Testing with nix would make it potentially easy to provide some native dependencies, like e.g. postgres, and would tie in nicely with providing good nix-shell dependencies.

I'd be interested in the full range of 

* "unit tests"
* "doc tests" and 
* "integration tests".

It is probably good to separate building tests from running tests.

Pinging some potentially interested users (sorry if you are not interested in this topic):  @P-E-Meunier @vitiral @Mic92 

I gladly take a full solution but I'd also be interested in pointers in how other languages solve this with nix or and outline on what would be a idiomatic way to achieve this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59177
