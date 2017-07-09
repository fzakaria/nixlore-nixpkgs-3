From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Stage 1 error : could not insert 'crc32c_intel': No such device
Date: Sun, 09 Jul 2017 08:16:23 +0000
Message-ID: <25734.c313906052@nixpkgs.nixlore.dev>
In-Reply-To: <25734@nixpkgs.nixlore.dev>
References: <25734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25734#issuecomment-313906052
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup https://github.com/torvalds/linux/blob/v4.10/arch/x86/crypto/crc32c-intel_glue.c#L4 

Your AMD CPU offers http://www.cpu-world.com/CPUs/K10/AMD-Athlon%20II%20X2%20270%20-%20ADX270OCK23GM%20(ADX270OCGMBOX).html (which does not contain SSE 4.2 support).

The solution is that whatever loads 'crc32c_intel' on your device should have an instruction test of some kind. 

When this is fixed for the AMD code path, it might be fixed for the Atom too.

Which kernel version are you using?
