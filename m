From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/tests/installer: support useEFIBoot
Date: Mon, 19 Dec 2022 02:09:52 +0000
Message-ID: <73768.c1356989116@nixpkgs.nixlore.dev>
In-Reply-To: <73768@nixpkgs.nixlore.dev>
References: <73768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73768#issuecomment-1356989116
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that at the time what was missing was not testing UEFI boot, but testing the entire installation *including EFI vars support*.

At the time, the installer would install to the EFI fallback loaded location, which means that any regressions pertaining to EFI vars and boot order not working for any reason would not be caught.

(I have not checked to see if anything has changed about that)
