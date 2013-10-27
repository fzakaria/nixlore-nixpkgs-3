From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command_not_found_handle() gives inaccurate hint on how to install "gpg"
Date: Sun, 27 Oct 2013 10:09:31 +0000
Message-ID: <1126.c27166257@nixpkgs.nixlore.dev>
In-Reply-To: <1126@nixpkgs.nixlore.dev>
References: <1126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1126#issuecomment-27166257
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that there are multiple versions of gnupg available in Nixpkgs:

```
$ nix-env -qaP gnupg
gnupg1orig  gnupg-1.4.15
gnupg       gnupg-2.0.22
gnupg2_1    gnupg-2.1pre-git20120407
```

The package `gnupg-1.4.15` contains a `gpg` binary, but the command `nix-env -i gnupg` installs the newer version, `gnupg-2.0.22` instead. Arguably, this is a corner case that's handled badly by the package suggestion hook.
