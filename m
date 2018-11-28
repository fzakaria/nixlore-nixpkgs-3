From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Wed, 28 Nov 2018 20:53:30 +0000
Message-ID: <51025.c442600681@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-442600681
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try:

```
symlinks -r /nix/var/nix/profiles/per-user/root/channels/nixos
```

or

```
find . /nix/var/nix/profiles/per-user/root/channels/nixos -type l -xtype l
```

?
