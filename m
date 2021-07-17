From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl fails with a connection error when running nixos-install
Date: Sat, 17 Jul 2021 05:08:47 +0000
Message-ID: <27581.c881830265@nixpkgs.nixlore.dev>
In-Reply-To: <27581@nixpkgs.nixlore.dev>
References: <27581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27581#issuecomment-881830265
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still seeing this. To reproduce in the default GitLab CI Docker container:

```console
$ docker run --entrypoint=bash --interactive --rm --tty ruby:2.5
root@7c137a667605:/# install --directory --mode=755 /nix
root@7c137a667605:/# curl -L https://nixos.org/nix/install | sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  2619  100  2619    0     0   4054      0 --:--:-- --:--:-- --:--:--  4054
downloading Nix 2.3.14 binary tarball for x86_64-linux from 'https://releases.nixos.org/nix/nix-2.3.14/nix-2.3.14-x86_64-linux.tar.xz' to '/tmp/nix-binary-tarball-unpack.uiuujIQ6V8'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (7) Couldn't connect to server
sh: failed to download 'https://releases.nixos.org/nix/nix-2.3.14/nix-2.3.14-x86_64-linux.tar.xz'
```

The exact same command works fine in the host OS. More importantly, **`curl https://releases.nixos.org/nix/nix-2.3.14/nix-2.3.14-x86_64-linux.tar.xz | wc` _also_ works fine in the container,** so the installer must be doing something wrong.
