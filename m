From: "mosa-riel" <mosa-riel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helium-bin: init at 0.23.4.1
Date: Sat, 02 Jan 2027 14:11:41 +0000
Message-ID: <605069.c8308735940@nixpkgs.nixlore.dev>
In-Reply-To: <605069@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069#issuecomment-8308735940
X-GitHub-Login: mosa-riel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, also did some tests on native x86_64-linux hardware since I am running an outdated version of Helium for a while.

Environment:

- TUXEDO InfinityBook Pro AMD Gen10
- AMD Ryzen AI 9 HX 370, Radeon 890M (Mesa 26.3.3)
- NixOS 26.11
- Linux 6.18.71
- GNOME 51.2 (Wayland), `NIXOS_OZONE_WL` unset
- PR commit c12193d

Tested:

- package build
- browser launch with an existing Helium 0.19.4.1 profile (migrated fine)
- general browsing
- extensions (Chrome Web Store and unpacked)
- bitwarden
- passkey sign-in bitwarden
- video playback with audio
- hardware video decoding (VA-API: H.264, VP9, HEVC and AV1 listed in `helium://gpu`) - this didn't work in my version before
- screen-sharing
- file upload and download

Runs on Wayland without `NIXOS_OZONE_WL`; WebGL and WebGPU are hardware accelerated.
No packaging-related issues encountered.
Generally did not encounter any issues as well.
