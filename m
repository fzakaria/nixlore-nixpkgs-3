From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: handle ide diskInterface properly
Date: Sun, 27 Dec 2026 09:40:03 +0000
Message-ID: <605056.r6520470453@nixpkgs.nixlore.dev>
In-Reply-To: <605056@nixpkgs.nixlore.dev>
References: <605056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605056#pullrequestreview-6520470453
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this same bug recently and started fixing it, but then found that qemu aarch64 has no built-in ide bus, and so ended up adding ahci support instead in https://github.com/NixOS/nixpkgs/pull/607912.

Does ahci work for your usecase too? If so, maybe we can drop this ide enum value (I have a draft in https://github.com/NixOS/nixpkgs/pull/607942) since it's been broken since 2019 anyway.
