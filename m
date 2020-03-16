From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: "Halo: The Master Chief Collection" fails to run on Proton
Date: Mon, 16 Mar 2020 17:24:06 +0000
Message-ID: <76516.c599663719@nixpkgs.nixlore.dev>
In-Reply-To: <76516@nixpkgs.nixlore.dev>
References: <76516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76516#issuecomment-599663719
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @shirona, trough trial and error I got Halo: MCC running on nixos-20.03pre with the following entry on systemPackages:

`(steam.override { extraPkgs = pkgs: [ cabextract gnutls openldap winetricks ]; nativeOnly = true; })`

Hope it helps
