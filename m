From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Our current (after-staging-merge) lacks CC environment variable for the gcc variety
Date: Sat, 15 Nov 2014 19:44:40 +0000
Message-ID: <4997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4997
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tex4ht used `$CC -o …` commands; now these work on clangStdenv, but not on gcc stdenv.

I fixed it to use `${CC:-gcc}`. Is the `CC` environment variable situation intentional?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4997
