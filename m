From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Fix darwin build
Date: Mon, 04 Jun 2018 14:01:44 +0000
Message-ID: <41445.c394365334@nixpkgs.nixlore.dev>
In-Reply-To: <41445@nixpkgs.nixlore.dev>
References: <41445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41445#issuecomment-394365334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41445&attempt_id=63cecc23-5cc5-4e9e-abe9-bfc478c87778)

Attempted: gdal

Partial log (click to expand)
```
       int32       comp_type;    /* compression type */
       ^~~~~
/build/hdf-4.2.13/hdf/src/hproto.h:1954:18: error: unknown type name 'int32'; did you mean 'int'?
                 (int32 vkey, int32 eltpos);
                  ^~~~~
                  int
/build/hdf-4.2.13/hdf/src/hproto.h:1945:29: error: unknown type name 'intn'; did you mean 'int'?
building of '/nix/store/0xmp6938hkam4sfd4i3wn5qd2l4q9qab-hdf-4.2.13.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/7bzh635gzbsx0hvw9vxk942dywjlcvda-gdal-2.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7bzh635gzbsx0hvw9vxk942dywjlcvda-gdal-2.3.0.drv' failed
```
