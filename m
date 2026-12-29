From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 02:36:04 +0000
Message-ID: <596488.c8171901061@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-8171901061
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229023604.mULRMT-boocSkgEJ3wxQvikwTXQrunzDFKTcik8qqwA@z>

Finally, got it to work!, with [this branch](https://github.com/andre4ik3/nixpkgs/commit/bc7273feff6d421a3aba3edc1162f85d0e37337d), and the following:
```sh
mesa="$(nix build --print-out-paths ".#mesa")"
wine="$(nix build --print-out-paths ".#wine64Packages.staging")"

# to use kosmickrisp instead of moltenvk
export VK_DRIVER_FILES="$mesa/share/vulkan/icd.d/kosmickrisp_mesa_icd.aarch64.json"

sudo amfi allow "$wine/lib/wine/aarch64-unix/wine.app"
"$wine/bin/wine" ~/Downloads/vulkancapsviewer_4.14_win64/release/vulkanCapsViewer.exe
```
https://github.com/user-attachments/assets/18c61d67-0b2c-45ba-84b7-1aec42c3b26f
