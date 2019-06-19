From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to run singularity as non-root user because of the privilege to operate /dev/loop*
Date: Wed, 19 Jun 2019 01:55:37 +0000
Message-ID: <49683.c503375022@nixpkgs.nixlore.dev>
In-Reply-To: <49683@nixpkgs.nixlore.dev>
References: <49683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49683#issuecomment-503375022
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo ah good to know! That did take care of the missing directory issue (after removing the directory and rebuilding my system without the activation script entry). however, I still get this error:

```
$ singularity shell -u -C library://sylabsed/examples/lolcow
WARNING: Authentication token file not found : Only pulls of public images will succeed
FATAL:   container creation failed: mount error: can't mount image /proc/self/fd/8: failed to find loop device: could not attach image file too loop device: permission denied
```

As far as I can see, the singularity that is on my path is not SUID:

```
$ ls -la /nix/store/3354dylgdq9rwif9gzw9nqrdsy265qsd-singularity-3.0.1-bin/bin/singularity
-r-xr-xr-x 1 root root 24283272 Jan  1  1970 /nix/store/3354dylgdq9rwif9gzw9nqrdsy265qsd-singularity-3.0.1-bin/bin/singularity
```
