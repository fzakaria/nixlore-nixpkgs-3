From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3b misses cdrkit dependency
Date: Wed, 28 Jan 2015 15:39:59 +0000
Message-ID: <6002.c71855336@nixpkgs.nixlore.dev>
In-Reply-To: <6002@nixpkgs.nixlore.dev>
References: <6002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6002#issuecomment-71855336
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue, and cannot be fixed with the current architecture of Nix. The `cdrecord` executable must be setuid-root, so it cannot reside in the store. Adding the dependency to the K3B package will not help.

As a workaround, we should add a NixOS option, such as `programs.k3b.enable` which installs K3B and cdrkit into the system environment.
