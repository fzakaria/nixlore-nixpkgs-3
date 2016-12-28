From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Wed, 28 Dec 2016 13:46:22 +0000
Message-ID: <21150.c269479081@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-269479081
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still on the `/run/nss-modules` vs nscd discussion: It's not just the `libnss` ABI stability that needs consideration but also any dependent shared libraries of the NSS module itself. E.g. `libnss_hostname.so` has this:

````
	libcap.so.2 => /nix/store/73zh7aw558bdahk27j4l825wiz46p1g8-libcap-2.25-lib/lib/libcap.so.2 (0x00007f6fe145d000)
````

I don't know if it applies to `__libc_dlopen` used by glibc when loading the NSS module, but at least in some other cases (https://github.com/NixOS/nixpkgs/issues/16779) impurely loaded shared library dependencies have been incompatible with a different version of the corresponding library causing really weird failure modes.

Maybe it's worth asking the glibc folks for a better way of doing this non-caching passthru with nscd (and support for automount maps). I'd imagine other distros would find this use case useful as well.
