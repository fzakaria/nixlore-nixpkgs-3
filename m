From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add `*Platform.is*` predicates and alias `stdenv.is*` to `hostPlatform`'s
Date: Sun, 21 May 2017 19:06:21 +0000
Message-ID: <25976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25976
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As discussed in https://github.com/NixOS/nixpkgs/issues/14965, The old notation is vague on which platform is being inspected. Worse, users probably mean the host platform, but in fact are inspecting the build platform.

This PR doesn't actually replace the old notation, but sets everything up so a simple/stupid replace can be done as a follow-up:

 - `*Platform.is*` shorthand is now defined
 - `stdenv.is*` is just taken from `hostPlatform.is*`

Also infer `{build,host,target}.libc`, which is a first step for the ideas in https://github.com/NixOS/nixpkgs/issues/6221

CC @vcunat @copumpkin 

[@kmicklas Your branch we paired on the other day should be rebased on this one, once it's merged. (Otherwise will be lots of merge conflicts.)]

###### Things done

~~No hashes should be changed; need to check that.~~ I assume cause travis completed there was no-mass rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25976
base-commit: abe0da425bb887df59c6b29aacf1a664b7cd646c
