From: "lesscodeless" <lesscodeless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNAT Invalid command line option, can't compile Ada code
Date: Wed, 18 Oct 2017 11:37:19 +0000
Message-ID: <30533.c337562792@nixpkgs.nixlore.dev>
In-Reply-To: <30533@nixpkgs.nixlore.dev>
References: <30533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30533#issuecomment-337562792
X-GitHub-Login: lesscodeless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Additional information**
As can be seen in the trail below it's the hardning script that adds the invalid command line options.

/nix/store/w7n604zqlncab02gxyf5kld19wl5v8k6-gnat-wrapper-4.5.4/bin/gnatlink
`extraAfter=("--GCC=/nix/store/w7n604zqlncab02gxyf5kld19wl5v8k6-gnat-wrapper-4.5.4/bin/gcc")`

/nix/store/w7n604zqlncab02gxyf5kld19wl5v8k6-gnat-wrapper-4.5.4/bin/gcc
`source /nix/store/w7n604zqlncab02gxyf5kld19wl5v8k6-gnat-wrapper-4.5.4/nix-support/add-hardening.sh`

/nix/store/w7n604zqlncab02gxyf5kld19wl5v8k6-gnat-wrapper-4.5.4/nix-support/add-hardening.sh
`hardeningFlags=(fortify stackprotector pic strictoverflow format relro bindnow)`

In nixpkgs these files are:
```
nixpkgs/pkgs/build-support/cc-wrapper/gnatlink-wrapper.sh
nixpkgs/pkgs/build-support/cc-wrapper/cc-wrapper.sh
nixpkgs/pkgs/build-support/cc-wrapper/add-hardening.sh
```
