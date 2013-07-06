From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pyaudio: fix build on darwin
Date: Sat, 06 Jul 2013 09:17:57 +0000
Message-ID: <720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/720
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `portaudio`: remove `alsaLib` from build inputs, add '--build=x86_64'
  '--with-host-os=darwin' to configureFlags, add
  framework header files, copy darwin-specific header on install,
  build with `gccApple` (resolves a variety of syntax errors in the source),
  patch Makefile and libtool to remove specific references to 10.4 SDK
- `pyaudio`: build with '--static-link' flag, set correct PORTAUDIO_PATH
  environment variable

---
GitHub: https://github.com/NixOS/nixpkgs/pull/720
base-commit: da7db90068a435c754110f6aea315c7b6aca772b
