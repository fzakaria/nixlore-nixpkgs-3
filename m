From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not connect to wpa_supplicant: (nil) - re-trying
Date: Mon, 16 Aug 2021 14:09:19 +0000
Message-ID: <59959.c899541906@nixpkgs.nixlore.dev>
In-Reply-To: <59959@nixpkgs.nixlore.dev>
References: <59959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59959#issuecomment-899541906
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summing up, we now:
1. warn if `/etc/wpa_supplicant.conf` is present but unsued (https://github.com/NixOS/nixpkgs/pull/96263)
2. allow mixed declarative and imperative configuration (https://github.com/NixOS/nixpkgs/pull/113716)
3. write the configuration if the control socket is enabled (https://github.com/NixOS/nixpkgs/pull/93813)

The only thing left is enabling the control socket in the NixOS installer, for which I opened: https://github.com/NixOS/nixpkgs/pull/134030.
