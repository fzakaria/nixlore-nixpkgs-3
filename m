From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i fails due to "unsupported builtin function 'buildenv'"
Date: Fri, 22 Jun 2018 05:02:11 +0000
Message-ID: <42319.c399321444@nixpkgs.nixlore.dev>
In-Reply-To: <42319@nixpkgs.nixlore.dev>
References: <42319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42319#issuecomment-399321444
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Only `nix-env` seem to have problem. I still can use `nix-shell` and `nixos-rebuild`. Should I open a new issue?

~~~~
[wizzup@ ~]$ nix-shell -p hello

[nix-shell:~]$ which hello
/nix/store/84sxm540ssjq9k98xdcwc6hw6mrx972k-hello-2.10/bin/hello

[nix-shell:~]$ exit
[wizzup@ ~]$ nix-env -i hello
error: attribute 'callPackage' missing, at /nix/store/d2nk7k1rr1rv5ai9hwzssvy6gkxsknmn-nixos/nixos/pkgs/applications/altcoins/default.nix:76:11

[wizzup@ ~]$ nix-build '<nixpkgs>' -A hello
/nix/store/84sxm540ssjq9k98xdcwc6hw6mrx972k-hello-2.10
~~~~
