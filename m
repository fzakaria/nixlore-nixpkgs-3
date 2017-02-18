From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vapoursynth: disable OCR by default
Date: Sat, 18 Feb 2017 15:37:50 +0000
Message-ID: <22943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22943
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Vapoursynth uses tesseract for the `ocr.Recognize()` function.
By disabling the OCR support the closure size of vapoursynth gets reduced by 1.2GB, so building mpv with vapoursynth enabled now increase the size by "only" 92MB.

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change
- [x] Tested execution of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22943
base-commit: 2b0469c48f3211425ed06ae3ee5f257f97d9753c
