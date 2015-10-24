From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start display-manager.service on LiveCD
Date: Sat, 24 Oct 2015 03:45:35 +0000
Message-ID: <10381.c150748721@nixpkgs.nixlore.dev>
In-Reply-To: <10381@nixpkgs.nixlore.dev>
References: <10381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10381#issuecomment-150748721
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further testing has shown that as long as "Launch Video OpROM policy" is set to BIOS/Legacy mode, the `start display-manager` works. It works regardless of whether the computer is booted into UEFI or BIOS. **Only when the Video OpROM is UEFI does the `start display-manager` fail**. @cstrahan perhaps you can try to see if switching that option in the BIOS changes anything for you.

The nomodeset removal didn't work for me.
