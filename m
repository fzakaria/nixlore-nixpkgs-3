From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] openssh: clean up and move to by-name
Date: Tue, 29 Dec 2026 00:09:22 +0000
Message-ID: <608718.c8168726241@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#issuecomment-8168726241
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229000922._7W72fv8aeDfasjNgi44e-1vLSLKM3Lwva-YqIo3rdI@z>

> Removed opensshPackages since by-name doesn't allow openssh to be an override of it.

Check `pkgs/os-specific/linux/selinux/default.nix` for an example of how we moved all of SELinux to by-name, but still maintain selinuxPackages. We just expose it from the toplevel attributes
