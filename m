From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sign bootloader to make it compatible with UEFI secure boot?
Date: Sun, 26 Sep 2021 21:31:20 +0000
Message-ID: <42127.c927375005@nixpkgs.nixlore.dev>
In-Reply-To: <42127@nixpkgs.nixlore.dev>
References: <42127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42127#issuecomment-927375005
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every single component of the boot process and OS needs to be authenticated, i.e. all of shim (done), boot loader (done), kernel (done), initrd (missing so far), OS binary resources (missing so far), OS configuration and state (missing so far), the user's home (missing so far).

Authentication of OS binary resources and OS configuration/state would be an ideal use-case for Nix since all our paths are read-only and could therefore be covered by fsverity: https://github.com/NixOS/nix/issues/4917
