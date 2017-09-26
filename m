From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackage.yi : build failed on missing dependencies.
Date: Tue, 26 Sep 2017 03:09:09 +0000
Message-ID: <28311.c332073603@nixpkgs.nixlore.dev>
In-Reply-To: <28311@nixpkgs.nixlore.dev>
References: <28311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28311#issuecomment-332073603
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix build dependencies pay no attention to versions, and instead work around this fact by providing *more* packages with the version number in the name. (See "closed" issue #9682)

In order to use the correct version, we need to override packages with the newly version-included-in-name packages.

(See #28248)
