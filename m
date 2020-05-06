From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code: MS
Date: Wed, 06 May 2020 21:43:50 +0000
Message-ID: <87064.c624907212@nixpkgs.nixlore.dev>
In-Reply-To: <87064@nixpkgs.nixlore.dev>
References: <87064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87064#issuecomment-624907212
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can patch the interpreters:

```sh
#!/usr/bin/env nix-shell
#! nix-shell -i sh -p patchelf gcc

# todo install 
    # checkNetCoreDeps  gcr liburcu openssl-1.0 krb5 icu zlib
    # checkKeyringDeps  gnome-keyring libsecret
    # checkBrowserDeps  desktop-file-utils xorg-xprop

# TODO env var for vscode location
find ~/.vscode/extensions/ -type f -perm -100 -print0 | xargs -0 file \
| grep 'interpreter /lib' | cut -d: -f1 | while read f; do
	# TODO grab actual interpreter
	patchelf --set-interpreter /nix/store/bwzra330vib0ik4d3l8rq6gp6y2ah1fr-glibc-2.30/lib/ld-linux-x86-64.so.2 "$f"
	# TODO rpath other dependencies, libstdc++
done
```

It seems that the NixPkgs install is also missing some libraries, I get prompted to install them, explanations at https://docs.microsoft.com/en-us/visualstudio/liveshare/reference/linux#install-linux-prerequisites

Since these packages are used by extensions, I think the best way is to wrap vscode to put the extra deps into LD_LIBRARY_PATH :-/

That, or create and update each extension definition in nixpkgs
