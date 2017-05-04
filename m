From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nox: fix darwin build
Date: Thu, 04 May 2017 08:02:11 +0000
Message-ID: <25414.c299120413@nixpkgs.nixlore.dev>
In-Reply-To: <25414@nixpkgs.nixlore.dev>
References: <25414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25414#issuecomment-299120413
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit breaks PyLti on hydra because two pytest are propagated (see https://hydra.nixos.org/build/52313827). pytest should not be a propagatedBuildInput, otherwise there is no possibility to use a different version for different packages in the same closure, which happens to be needed.
