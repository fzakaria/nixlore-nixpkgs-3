From: "Doc-Steve" <Doc-Steve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP in initrd
Date: Sat, 27 Apr 2024 18:43:03 +0000
Message-ID: <63941.c2081126437@nixpkgs.nixlore.dev>
In-Reply-To: <63941@nixpkgs.nixlore.dev>
References: <63941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63941#issuecomment-2081126437
X-GitHub-Login: Doc-Steve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used these options (without `boot.kernelParams = [ "ip=dhcp" ];`)
```
boot.initrd.network.udhcpc.enable = true;
boot.initrd.network.flushBeforeStage2 = true;
```
Then `networking.networkmanager.enable = true;` worked.
