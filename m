From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libusb_=E2=86=92_libusb-compat-0=5F1,_libusb1_?= =?utf-8?q?=E2=87=A0_libusb?=
Date: Tue, 28 Apr 2020 12:03:50 +0000
Message-ID: <86165.rc416557249@nixpkgs.nixlore.dev>
In-Reply-To: <86165.patch.e89e2edc7349@nixpkgs.nixlore.dev>
References: <86165@nixpkgs.nixlore.dev> <86165.patch.e89e2edc7349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86165#discussion_r416557249
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero/default.nix b/pkgs/applications/blockchains/monero/default.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>      boost miniupnpc openssl unbound
>      cppzmq zeromq pcsclite readline
>      libsodium hidapi randomx rapidjson
> -    pythonProtobuf libusb

Are you sure about this? The code seems to be looking for `libusb-1.0`:

https://github.com/monero-project/monero/blob/28e0a28b96212abce237e7b94df78bd4541a66c1/cmake/FindLibUSB.cmake#L21

(same for monero-gui)
