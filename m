From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox: libgcc_s.so.1 must be installed for pthread_cancel to work.
Date: Mon, 28 May 2018 22:45:28 +0000
Message-ID: <41034.c392613190@nixpkgs.nixlore.dev>
In-Reply-To: <41034@nixpkgs.nixlore.dev>
References: <41034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41034#issuecomment-392613190
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mnacamura do you have any `/lib`, `/lib32` or `/lib64` in your filesystem? The latest re-implementation of the `buildFHSEnv` function will try to bind those directories into the dropbox chroot environment causing problems of either missing shared libraries or missing the elf interpreter (`ld-linux`). You shouldn’t have them on the standard nixos installation, but if for some reason you do have one, you need to get rid of them.
