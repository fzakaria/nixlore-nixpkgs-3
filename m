From: "DavidPesticcio" <DavidPesticcio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: non-nixos: Could not initialize GLX, Aborted (core dumped)
Date: Sun, 10 Nov 2024 15:02:51 +0000
Message-ID: <82959.c2466768981@nixpkgs.nixlore.dev>
In-Reply-To: <82959@nixpkgs.nixlore.dev>
References: <82959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82959#issuecomment-2466768981
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this snippet would likely work:

https://github.com/rszamszur/pkg-rcu/pull/5/files

Doing so manually worked for me:

`QT_XCB_GL_INTEGRATION=none zoom`
`QT_XCB_GL_INTEGRATION=none zoom-us`
`QT_XCB_GL_INTEGRATION=none krita`



```
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/dcj33zrynv22qh9nvfw6vch0hlagl2s4-nix-info
copying path '/nix/store/dcj33zrynv22qh9nvfw6vch0hlagl2s4-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44-1-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.2`
 - channels(root): `"home-manager-24.05.tar.gz, nixpkgs-24.05"`
 - nixpkgs: `/home/dp/.nix-defexpr/channels/nixpkgs`
```
