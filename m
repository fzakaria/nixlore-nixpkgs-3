From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-store --gc` somehow partially purges pinned (open) `nix-shell` environments
Date: Sun, 06 Mar 2016 12:54:24 +0000
Message-ID: <13712.c192884935@nixpkgs.nixlore.dev>
In-Reply-To: <13712@nixpkgs.nixlore.dev>
References: <13712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13712#issuecomment-192884935
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT the specific problem is with `nix-shell`'s handling of multiple-output derivations - it always realizes all outputs of the direct dependencies (which always includes bash, which has a `doc` output) but then the extra outputs aren't used by the shell so they don't appear as runtime gcroots.
