From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I access SELinux Python bindings?
Date: Tue, 22 Oct 2019 11:05:42 +0000
Message-ID: <70980.c544910201@nixpkgs.nixlore.dev>
In-Reply-To: <70980@nixpkgs.nixlore.dev>
References: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980#issuecomment-544910201
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar

For both:
```bash
env $(nix-build -E '(with import <nixpkgs> {}; python3.withPackages (pp: [ (pp.libselinux) ]))')/bin/python3 -c 'import selinux; print(selinux)'
```
and
```bash
nix run '(with import <nixpkgs> {}; python3.withPackages (pp: [ pp.libselinux ]))' -c python -c 'import selinux; print(selinux)'
```
I get: `error: attribute 'libselinux' missing, at (string):1:57`
