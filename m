From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Downgrade glibc in FHS user environment
Date: Sun, 28 May 2017 01:44:11 +0000
Message-ID: <26167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26167
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The update to glibc 2.25 broke some programs I used to run in a environment made with `buildFHSUserEnv`. Can you override glibc in the environment to use version 2.24?
I tried adding an overridden version to the targetPkgs but /usr/lib/libc.so still points to glibc-2.25.
The only way I found was fetching an older nixpkgs version and using its `buildFHSUserEnv`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26167
