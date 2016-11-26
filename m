From: "cruegge" <cruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Sat, 26 Nov 2016 22:49:28 +0000
Message-ID: <14697.c263090674@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-263090674
X-GitHub-Login: cruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there seems to be no way around patching `glibc`, and skimming the code, it does generally not look too complicated to do. The open problem is how to make things work on non-NixOS systems. A possible issue here is that it should be made sure that user-supplied nss modules do not get loaded by setuid programs. Therefore, either

- loading nss modules adheres to the secure-execution mode described in `ld.so(8)`, which might break setuid wrappers on NixOS, or
- the module search path in `/nix/var` is made root-writeable, which would be no real advantage over using `/run/nss-modules`, or
- a combination of both, like having a per-user plugin path that respects secure-execution, plus a system-wide root-only path.

One could also abuse the fact that there are usually (IIUC) no setuid binaries using Nix-installed libraries on non-NixOS systems, and make the plugin path root-writeable only on NixOS systems, but that somehow feels like a dirty solution.

Moreover, the problem is not really relevant for per-user Nix installations, since then you won't have setuid binaries linking to your stuff unless you already have some way to become root, so the question is in how many cases these issues actually occur. To put it differently: why would there be a system-wide Nix installation, but admins not willing to add some additional logic to set up the proper site-specific nss modules (if only we came up with a sufficiently simple way to do that)?

Also, none of this addresses possible versioning issues. A simple way might be to just have multiple plugin directories, like `/run/nss-modules/<unique-id-of-underlying-glibc>`.
