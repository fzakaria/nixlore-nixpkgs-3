From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/test-driver: EFI variables lose their flags on read
Date: Tue, 22 Dec 2026 09:22:22 +0000
Message-ID: <605034.c7945198093@nixpkgs.nixlore.dev>
In-Reply-To: <605034@nixpkgs.nixlore.dev>
References: <605034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605034#issuecomment-7945198093
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing "self.flags &= ~(0x1 | 0x2 | 0x4 | 0x8 | 0x10 | 0x20 | 0x40)" would fix this, and I can't see why it's needed.

Is it needed for anything?
