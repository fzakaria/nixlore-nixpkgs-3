From: "wwilson" <wwilson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Wed, 17 Nov 2021 04:06:59 +0000
Message-ID: <75888.c971160237@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-971160237
X-GitHub-Login: wwilson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A case unrelated to auto-optimize-store that we ran into recently: we built a container using dockertools that contained some of the same PAM definition files as the host. All kinds of asynchronous system processes add and remove hardlinks to the PAM files in the Nix store, and it's easy to cause a dockertools build to fail this way.

Applying the patch specifically to the copy of tar used by dockerTools is exactly what we've done in house, but that's only because we don't want to rebuild all of nixpkgs. In fact I think the Nix project _should_ patch pkgs.gnutar globally, because in theory this same issue could cause any build anywhere in Nix that happens to use Tar to fail nondeterministically.
