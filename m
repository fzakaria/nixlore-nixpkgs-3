From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Auto-upgrade fails when using fetchTarball with a .tar.gz
Date: Sun, 27 Aug 2017 07:44:31 +0000
Message-ID: <28527.c325182680@nixpkgs.nixlore.dev>
In-Reply-To: <28527@nixpkgs.nixlore.dev>
References: <28527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28527#issuecomment-325182680
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to override it in your own configuration.nix:

```
{
  systemd.services.nixos-upgrade.path = with pkgs; [  gnutar xz.bin gzip config.nix.package.out ];
}
```
