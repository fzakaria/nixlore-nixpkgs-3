From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java: multiple variations to install zulu on darwin and linux
Date: Tue, 15 Sep 2020 22:56:59 +0000
Message-ID: <56549.c693021825@nixpkgs.nixlore.dev>
In-Reply-To: <56549@nixpkgs.nixlore.dev>
References: <56549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56549#issuecomment-693021825
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently on unstable, `zulu8` refuses to install, while `jdk` seems to work fine.

```
❯ nix-shell -p zulu8
error: Package ‘libpciaccess-0.16’ in /nix/store/5ihk0s5j4jlixwn282lpv9561q8xhcs4-nixpkgs-21.03pre243353.6d4b93323e7/nixpkgs/pkgs/servers/x11/xorg/default.nix:1135 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

Yet `jdk` seem to in fact _be_ Zulu...

```
[nix-shell:~]$ java -version
openjdk version "1.8.0_202"
OpenJDK Runtime Environment (Zulu 8.36.0.1-CA-macosx) (build 1.8.0_202-b05)
OpenJDK 64-Bit Server VM (Zulu 8.36.0.1-CA-macosx) (build 25.202-b05, mixed mode)
```
