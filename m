From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "audit: 2.4.4 -> 2.6.6"
Date: Sat, 27 Aug 2016 11:57:44 +0000
Message-ID: <18027.c242913084@nixpkgs.nixlore.dev>
In-Reply-To: <18027@nixpkgs.nixlore.dev>
References: <18027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18027#issuecomment-242913084
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Just tried.

```
security.audit.enable = false;
boot.kernelParams = [ "audit=0" ];
```

(https://github.com/NixOS/nixpkgs/issues/16590)

The service was disable BUT lightdm still halted :(
