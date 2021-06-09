From: "maurges" <maurges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cuda-8.0 derivation does not build
Date: Wed, 09 Jun 2021 13:11:02 +0000
Message-ID: <27913.c857681162@nixpkgs.nixlore.dev>
In-Reply-To: <27913@nixpkgs.nixlore.dev>
References: <27913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27913#issuecomment-857681162
X-GitHub-Login: maurges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's 2021 and I've encountered this issue with `cudatoolkit-11.0.3`. After exploring for a bit, this is what i found. The error about `/dev/tty` is just a red herring, the real issue is that some error message was going to be written there. In my case it was like this:
```
/nix/store/541jmc8r3yvk8bq2vmrhw1bm3ay6n58a-cuda_11.0.3_450.51.06_linux.run: line 215: /dev/tty: No such device or address
/nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: line 1309: 15323 Terminated

$ # get the real error
$ sed '215!d' /nix/store/541jmc8r3yvk8bq2vmrhw1bm3ay6n58a-cuda_11.0.3_450.51.06_linux.run

tar $1vf - 2>&1 || { echo Extraction failed. > /dev/tty; echo Ensure there is enough space in $TMPROOT and that the installation package is not corrupt > /dev/tty; kill -15 $$; }
```
So that's why the problem was fixed by some by increasing disk size. In my case though, it was extracting into tmpfs, and I don't have enough RAM for such a chonky blob of proprietary. So I fixed it by running `TMPDIR=/tmp nix-shell mycudashell.nix`
