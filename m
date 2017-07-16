From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cc-wrapper: Always export environment variables for binutils
Date: Sun, 16 Jul 2017 00:26:02 +0000
Message-ID: <27415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27415
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Before, this only happened when cross compiling. This is less of a hack (and soon the entire `preWrap` script will go), uniformity is good.

###### Things done

Built Linux and Darwin stdenvs.

----

CC @ali-abrar This narrows down the bugs we've seen to the `infixSalt`-ing, basically.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27415
base-commit: c3d9ec531b53aa42fce7c6df8527d8b591d56a68
