From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] a single version attribute for expressions previously using "majorVersion"
Date: Thu, 01 Mar 2018 14:36:47 +0000
Message-ID: <36168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36168
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many packages in nixpkgs split the version string into a "major" and "minor" part because the upstream source distribution URL is something like "/project/2.3/projectname-2.3.4.tar.gz". This PR introduces a new function `majorMinorVersion` that lets us declare the version with a single attribute, allowing for easier expression updating via tooling. 

Say the package is at version "1.2.3", the expressions currently use the terminology `majorVersion` to mean "1.2", and `minorVersion` to mean "3". I chose to use the Semantic Versioning terminology in this function, which means `majorMinorVersion` refers to "1.2" ("3" would be the "patch" part of the version, but isn't relevant to this). I don't care too much about the name, though I did think about it carefully, so if someone some other preference that's fine.

This PR includes an example usage of `majorMinorVersion` in the haproxy package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36168
base-commit: 4ee9d0508653de1d626c1ee81374acdd422fc37d
