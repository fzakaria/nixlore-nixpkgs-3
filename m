From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools.*: Assertion against building for Darwin
Date: Fri, 17 Jan 2020 19:16:22 +0000
Message-ID: <77952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77952
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Building a docker image with Darwin binaries just yields a confusing
error when ran:

    standard_init_linux.go:211: exec user process caused "exec format error"

This change prevents people from building such images in the first place

This PR is sponsored by Niteo :sparkles: 

Ping @grahamc @zupo 

###### Things done

- [x] Verified that the assertion is not triggered on Linux
- [x] Verified that the assertion is triggered on macOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77952
base-commit: 267c5332e73475fbb385c8550ce58d8958b5358a
