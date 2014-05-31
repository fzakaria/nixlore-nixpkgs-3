From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Correctly patch the rpath for GHC-built executables on Darwin
Date: Sat, 31 May 2014 22:36:18 +0000
Message-ID: <2743.c44762106@nixpkgs.nixlore.dev>
In-Reply-To: <2743@nixpkgs.nixlore.dev>
References: <2743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2743#issuecomment-44762106
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @vcunat I'm wondering if we want to make this change deeper into the system as well, say in the stdenv for darwin.  I've noticed other packages either manually patching the rpath, as I've done, or building a wrapper script to set `DYLD_LIBRARY_PATH`.  We should be fixing the rpath for all executables built by Nix on Darwin, since it is a non-invasive change for those that don't actually need it.  It may mean building everything with `-headerpad_max_install_names` though.
