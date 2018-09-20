From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ansible fails to run in `nix-shell`, when other package (`yq`) is also a dependency.
Date: Thu, 20 Sep 2018 06:37:12 +0000
Message-ID: <46789.c423057953@nixpkgs.nixlore.dev>
In-Reply-To: <46789@nixpkgs.nixlore.dev>
References: <46789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46789#issuecomment-423057953
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` is intended for opening a shell to develop a package. In this case, you would like to simply have a shell with the listed packages on your `$PATH`. In that case, use `nix run`. Contrary to `nix-shell`, this won't execute any setup hooks, and thus `PYTHONPATH` won't be exported.

```
$ nix run nixpkgs.ansible nixpkgs.yq -c ansible --version
```
