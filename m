From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: init at 1.3.7
Date: Sun, 21 Apr 2019 15:57:03 +0000
Message-ID: <52988.c485262526@nixpkgs.nixlore.dev>
In-Reply-To: <52988@nixpkgs.nixlore.dev>
References: <52988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52988#issuecomment-485262526
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By loading on demand, I expect you mean calls modprobe? If so it should work as long as the package is added to `boot.extraModulePackages` (and the call to modprobe/insmod does not hardcode the module path). If it does hardcode the path, that can be patched out.

I think I was wrong to raise the concern about duplicated stuff in the system closure, I have not looked but `extraModulePackages` probably only copies kernel modules anyway. There will still be some wasted bandwidth & work in the linux driver+userspace scenario, however. This could be solved by simply defaulting `withDriver = true` when building for linux.
