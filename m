From: "dehaas-j" <dehaas-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Updated Arduino to 1.6.0
Date: Wed, 04 Mar 2015 16:16:46 +0000
Message-ID: <6657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6657
X-GitHub-Login: dehaas-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the arduino expression to build version 1.6.0 rather than 1.0.6. postInstall ensures that the rpaths of the prebuilt binaries (which Arduino's build process pulls in)  are set so that all shared libraries are found. 

The expression also creates a .desktop file if withGui == true.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6657
base-commit: c502efc72aea0636195a6df67a8e6ba801c70cbc
