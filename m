From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3[7,8]Packages.scipy fails to build on master
Date: Tue, 21 Apr 2020 00:33:14 +0000
Message-ID: <85637.c616880640@nixpkgs.nixlore.dev>
In-Reply-To: <85637@nixpkgs.nixlore.dev>
References: <85637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85637#issuecomment-616880640
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just had an issue which may be related when upgrading, numpy fails to build indeed, complaining about blas/lapack missing, while it was working before.

Are you sure that it's numpy failing? I think scipy uses numpy internally for building. I can build numpy (``nix-build -A python37Packages.numpy``), but not scipy (``nix-build -A python37Packages.scipy``). My error message for scipy was looking similar to what you were seeing.
