From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_gpu: init at 20190124
Date: Wed, 03 Jul 2019 13:35:24 +0000
Message-ID: <63608.c508095753@nixpkgs.nixlore.dev>
In-Reply-To: <63608@nixpkgs.nixlore.dev>
References: <63608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63608#issuecomment-508095753
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanders What I just did:

  - Enable the demos via the CMake flag
  - Install the demos in `postInstall` via:
```
  postInstall = ''
    mkdir $out/bin
    cp demos/*-demo $out/bin
  '';
```
  - `nix-build` the derivation
  - `cd` into the demos folder from a checked-out copy
  - run, for example, the `simple-shader-example`

Now, this isn't an ideal test. Do you think that I should package the demos somehow? If so, I'd have to install the demos and the accompanying data folder.
