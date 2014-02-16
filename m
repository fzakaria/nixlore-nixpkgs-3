From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Which package provides file "foo"
Date: Sun, 16 Feb 2014 10:53:29 +0000
Message-ID: <1751.c35191890@nixpkgs.nixlore.dev>
In-Reply-To: <1751@nixpkgs.nixlore.dev>
References: <1751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1751#issuecomment-35191890
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -qaP some-package` only matches the exact name "some-package", not "_some-package_" (wildcard at each end). You may want to use `nix-env -qaP | grep some-package` instead.

In the case of "gitk" it isn't listed no matter how you search, because it is not a separate package but included in the "git" package.

Nix has a "command-not-found" functionality similar to Ubuntu. If you try to run a command and it isn't installed on your system, nix will suggest a package that provides that binary. This functionality is provided by Hydra which builds a sqlite database of files from packages' /bin and /sbin directories. When you update your channel sources you also get a copy of this database.

A more general "file index" built by Hydra would be really nice to have, similar to "apt-file" on Debian/Ubuntu. That way we could locate which package any file is located in, not just binaries. 

For example, figuring out what package to install to provide "some-header.h" would be nice.
