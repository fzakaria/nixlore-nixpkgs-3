From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID wrappers (i.e. `sudo`) do not work in FHSEnvs
Date: Tue, 04 Jun 2024 13:17:31 +0000
Message-ID: <69338.c2147514911@nixpkgs.nixlore.dev>
In-Reply-To: <69338@nixpkgs.nixlore.dev>
References: <69338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69338#issuecomment-2147514911
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so apparently polkit (via `pkexec`) still *requires* SUID and will immediately exit with `pkexec must be setuid root` if it doesn't have SUID.

But somehow this must be working within flatpak and friends?

Perhaps it's safe to allow SUID in any case on polkit because it does its own internal userns-aware checking using a privileged daemon that cannot be fooled by a malicious userns? Figuring this out feels like the logical next step.
