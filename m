From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd service disables AppArmor support because it cannot find apparmor_parser
Date: Sat, 11 May 2019 16:53:35 +0000
Message-ID: <56535.c491527055@nixpkgs.nixlore.dev>
In-Reply-To: <56535@nixpkgs.nixlore.dev>
References: <56535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56535#issuecomment-491527055
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stefano-m you could try addding `pkgs.apparmor-parser` to the lxd service's path. As long as the profiles are loaded, however, it shouldn't matter, unless lxd uses the presence of `apparmor_parser` to determine whether to load additional profiles or whatever.

EDIT: typo'd the package name
