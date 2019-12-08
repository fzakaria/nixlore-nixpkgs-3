From: "scintill" <scintill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS setuid wrapper prevent running sudo in user namespace
Date: Sun, 08 Dec 2019 06:27:58 +0000
Message-ID: <42117.c562917137@nixpkgs.nixlore.dev>
In-Reply-To: <42117@nixpkgs.nixlore.dev>
References: <42117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42117#issuecomment-562917137
X-GitHub-Login: scintill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the activation script in a chroot in the namespace creates wrappers with the right ownership (though it also reported other errors.) Unfortunately, in the case of trying to drop to regular user with `su` or `chroot`, I then get `setgid: Invalid argument` or `chroot: failed to set supplemental groups: Operation not permitted`. I believe it has to do with the kernel checking `gid_map`, but don't understand more than that yet.

Edit: if you're already root in the namespace, you can also just bypass the wrapper (execute the path in e.g. `su.real`), but I ran into issues that are probably not strictly NixOS-specific, such as the above, or `sudo` bailing because it's `.so` files are not owned by root as viewed from within the namespace.
