From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Writes stall using LUKS on Atom 3xxx Processor
Date: Wed, 28 Nov 2018 21:31:07 +0000
Message-ID: <40282.c442612002@nixpkgs.nixlore.dev>
In-Reply-To: <40282@nixpkgs.nixlore.dev>
References: <40282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40282#issuecomment-442612002
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When blacklisting the QAT modules as hinted by the linked bugzilla report the kernel no longer stalls when encrypting data.

```
  boot.blacklistedKernelModules = [ "intel_qat" "qat_c3xxx" ];
```
