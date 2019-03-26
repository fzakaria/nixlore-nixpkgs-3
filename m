From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/grpcio: fix darwin build
Date: Tue, 26 Mar 2019 13:22:21 +0000
Message-ID: <44902.c476630360@nixpkgs.nixlore.dev>
In-Reply-To: <44902@nixpkgs.nixlore.dev>
References: <44902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44902#issuecomment-476630360
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I open a new issue I wanted to share my problem here, since it's similar. I'm not able to build grpcio on darwin because the boringssl build fails.

### Steps to reproduce
start a nix-shell with:
```
with import <nixpkgs> {};
(python36.withPackages (ps: [ ps.grpcio ])).env
```
### Technical details
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixpkgs-19.03pre169106.1a88aa9e0cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
