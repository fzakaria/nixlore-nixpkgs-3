From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_libusb_=E2=86=92_libusb-compat-0=5F1,_libusb1_?= =?utf-8?q?=E2=87=A0_libusb?=
Date: Tue, 28 Apr 2020 03:53:48 +0000
Message-ID: <86165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86165
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Until recently, `libusb-compat` propagated `libusb1` and many packages unknowingly used it to obtain `libusb1`. When https://github.com/NixOS/nixpkgs/pull/82944 removed this evil propagation, it broke many packages with such incorrect assumption. This patch trades the breakage of packages wanting libusb1 caused by the PR for a hopefully less common breakage of the packages relying on the compat library.

cc @flokli @samueldr @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86165
base-commit: 4f422e4efb539a88f978603d375a80f08b5270dc
