From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos: robustness of device mounts
Date: Sun, 12 Feb 2017 19:41:43 +0000
Message-ID: <1858.c279242670@nixpkgs.nixlore.dev>
In-Reply-To: <1858@nixpkgs.nixlore.dev>
References: <1858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1858#issuecomment-279242670
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems stalled, but the problem is important.
Would it suffice to document using `fileSystems.<name?>.options = [ "nofail" ]` for non-critical filesystems in https://nixos.org/nixos/manual/index.html#ch-file-systems ?
Otherwise, setting `nofail` by default can IMHO only reduce the number of whole-system crashes due to a filesystem failure and therefore seems worth a try.
