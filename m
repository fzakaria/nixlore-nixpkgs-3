From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-env -i emacs" installs "emacs-2048-game-20151026.1433"
Date: Wed, 13 Jan 2016 09:25:43 +0000
Message-ID: <12353.c171228785@nixpkgs.nixlore.dev>
In-Reply-To: <12353@nixpkgs.nixlore.dev>
References: <12353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12353#issuecomment-171228785
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, personally, I'd even go as far as turning our notion of `name` into a triple: name, version, and revision. Name and version are determined by upstream, and the revision is something we can use to denote Nix-specific information about the package, like build variants "with-crazy-XYZ-patch applied", etc. Furthermore, derivations should be allowed to specify a function attribute `__compare_version` that defines a total order on the (version,revision) tuple, i.e. packages can implement version comparison schemes that differ from the one Nix uses by default.
