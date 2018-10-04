From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: integrate a new CoreFoundation
Date: Thu, 04 Oct 2018 17:54:30 +0000
Message-ID: <46704.c427111787@nixpkgs.nixlore.dev>
In-Reply-To: <46704@nixpkgs.nixlore.dev>
References: <46704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46704#issuecomment-427111787
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin This ends up breaking building on macOS 10.11:

```
Undefined symbols for architecture x86_64:
  "_os_unfair_lock_lock", referenced from:
      __CFSuddenTerminationDisable in CFUtilities.c.o
      __CFSuddenTerminationEnable in CFUtilities.c.o
      __CFSuddenTerminationExitIfTerminationEnabled in CFUtilities.c.o
      __CFSuddenTerminationExitWhenTerminationEnabled in CFUtilities.c.o
      __CFMachPortCreateWithPort2 in CFMachPort.c.o
      ____CFMachPortCreateWithPort2_block_invoke in CFMachPort.c.o
      ___CFMachPortDeallocate in CFMachPort.c.o
      ...
  "_os_unfair_lock_unlock", referenced from:
      __CFSuddenTerminationDisable in CFUtilities.c.o
      __CFSuddenTerminationEnable in CFUtilities.c.o
      __CFSuddenTerminationExitIfTerminationEnabled in CFUtilities.c.o
      __CFSuddenTerminationExitWhenTerminationEnabled in CFUtilities.c.o
      __CFMachPortCreateWithPort2 in CFMachPort.c.o
      ____CFMachPortCreateWithPort2_block_invoke in CFMachPort.c.o
      ___CFMachPortDeallocate in CFMachPort.c.o
      ...
ld: symbol(s) not found for architecture x86_64
```

10.12 seems to be fine. Would it be okay to bump our minimum version to 10.12 everywhere?
