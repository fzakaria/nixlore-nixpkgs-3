From: "mineo" <mineo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: picard has unnecessary build inputs
Date: Thu, 05 Jan 2017 22:36:28 +0000
Message-ID: <21696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21696
X-GitHub-Login: mineo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

(I'm not using Nix, just looking at how it handles software I'm involved with, so I've removed parts of the issue template)

Looking at https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/picard/default.nix, I can see that the buildInputs include ffmpeg and libofa, but both of them are not need anymore since a few years ago (https://github.com/metabrainz/picard/commit/504052ffc50608dec5431fcae7e5cefc7b213c70). Together with libofa, the build dependency on pkgconfig is also gone.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21696
