From: "j-a-sunny" <j-a-sunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: ath11k wifi broken (affecting a lot of AMD Thinkpads)
Date: Tue, 29 Dec 2026 05:48:04 +0000
Message-ID: <608412.c8175880934@nixpkgs.nixlore.dev>
In-Reply-To: <608412@nixpkgs.nixlore.dev>
References: <608412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608412#issuecomment-8175880934
X-GitHub-Login: j-a-sunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also affected on HP EliteBook 845 14 inch G9 (AMD).

- Wi-Fi: Qualcomm QCNFA765 / WCN6855 hw2.1 (`17cb:1103`)
- Kernel: 7.3.9
- NixOS: unstable (27.05, build 20261216)
- linux-firmware: 20261224 (broken), 20261124 works
- Symptom: `ath11k_pci` fails with `failed to power up mhi: -110`, no wlan interface
- Workaround: pinning `linux-firmware` to the 20261124 release restores Wi-Fi

Confirming this is not kernel-version dependent (also reproduced on 6.x per upstream reports); downgrading only the firmware package fixes it.
