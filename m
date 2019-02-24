From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim-plugins: Added more vim plugins
Date: Sun, 24 Feb 2019 17:44:57 +0000
Message-ID: <56250.c466798617@nixpkgs.nixlore.dev>
In-Reply-To: <56250@nixpkgs.nixlore.dev>
References: <56250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56250#issuecomment-466798617
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Network access in the sandbox is only allowed for fixed-output derivations, ones where you supply a `sha256` argument, such as to `fetchurl`. This means that you need to know the content of the download in advance for it to match the hash, otherwise it will error.

Looking at the [install script](https://github.com/tbodt/deoplete-tabnine/blob/master/install.sh), it seems to just download tabnine binary, but always the latest one. The best course of action I think is to first package tabnine properly, by downloading the binary in a Nix build (of a specific version, which should give you a predictable hash) and potentially you need to `patchelf` the binary if you can't run it otherwise.

After you packaged tabnine in a package in `pkgs.tabnine`, (can be a single commit in this PR), you can use it as a dependency for the deoplete-tabnine build, but then you need to make sure that deoplete-tabnine can find the tabnine binary in the Nix tabnine package. To do this the best way is to patch deoplete-tabnine right here: https://github.com/tbodt/deoplete-tabnine/blob/09d2e024ea125aba7ce3aaee373a12a46f02ed1f/rplugin/python3/deoplete/sources/tabnine.py#L139. You can do this with something like
```nix
{
  postPatch = ''
    substituteInPlace rplugin/python3/deoplete/sources/tabnine.py \
      --replace "path = get_tabnine_path(binary_dir)" "path = ${tabnine}/bin/TabNine"
  '';
}
```

I'm not occasionally not too active on GitHub, if you need faster help I recommend the IRC channel for Nix/NixOS, which is #nixos on Freenode.
