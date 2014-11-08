From: "vlstill" <vlstill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rubber: Disable etex detection.
Date: Sat, 08 Nov 2014 13:35:06 +0000
Message-ID: <4889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4889
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If etex detection is running it forces LaTeX files using etex package to
be compiled with elatex which is no longer part of current TexLive,
efectivelly making it impossible to simply compile them without hacking
through rubber's commandline option.
I took this fix from fedora .spec for rubber.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4889
base-commit: 7885c2ed12a353aa92da2087b2ba1e6adac7c069
