From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox in bootstrap-tools doesn't work in WSL
Date: Fri, 07 Aug 2020 19:21:07 +0000
Message-ID: <24954.c670673879@nixpkgs.nixlore.dev>
In-Reply-To: <24954@nixpkgs.nixlore.dev>
References: <24954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24954#issuecomment-670673879
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I see it, we have a few options for closing this issue:

* We could try to pursue making the `glibc.x86_64-linux` bootstrap actually be a `x86_64` binary.
  * Would there be other benefits to doing this or would it only matter for WSL1?
  * Would this even fix the issue, given [@matthewbauer's comment](https://github.com/NixOS/nixpkgs/issues/24954#issuecomment-434553229)? 
* We could try to automatically detect WSL1 and pick a musl bootstrap instead of a glibc bootstrap.
   * This suffers from the same issues wrt [@matthewbauer's comment](https://github.com/NixOS/nixpkgs/issues/24954#issuecomment-434553229).
* We could accept that WSL1 is not very well supported out-of-the-box.
  * Given that Microsoft [recommends WSL2](https://docs.microsoft.com/en-us/windows/wsl/compare-versions#exceptions-for-using-wsl-1-rather-than-wsl-2) for most use-cases, this seems like an okay solution.
  * If we pick this option, we might consider improving documentation with the proposed work-arounds somewhere, i.e. `binfmts+qemu`, upgrading to WSL2 or potentially trying with a musl bootstrap.
