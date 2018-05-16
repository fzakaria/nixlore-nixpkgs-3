From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proposal/idea: setup-hook that scans for "unexpected" NT_GNU_ABI_TAG values
Date: Wed, 16 May 2018 18:18:06 +0000
Message-ID: <40578.c389616452@nixpkgs.nixlore.dev>
In-Reply-To: <40578@nixpkgs.nixlore.dev>
References: <40578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40578#issuecomment-389616452
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, we have this hack in `pkgs/development/libraries/glibc/common.nix` which affects the numbers:
````
      /* Allow running with RHEL 6 -like kernels.  The patch adds an exception
        for glibc to accept 2.6.32 and to tag the ELFs as 2.6.32-compatible
        (otherwise the loader would refuse libc).
        Note that glibc will fully work only on their heavily patched kernels
        and we lose early mismatch detection on 2.6.32.
````
If you have paths that have the new glibc but from the time before the patch was added, then that would explain the `3.2.0` entries.
