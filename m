From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $PATH is incorrect when running fish in a nix-shell
Date: Tue, 27 Sep 2016 08:10:41 +0000
Message-ID: <18946.c249796190@nixpkgs.nixlore.dev>
In-Reply-To: <18946@nixpkgs.nixlore.dev>
References: <18946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18946#issuecomment-249796190
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue doesn't seem to be related to nix-shell, as it's reproducible outside of it:

```
rasen@Larry ~ % export PATH=/my/dir/:$PATH
rasen@Larry ~ % echo $PATH
/my/dir/:/home/rasen/.local/bin:/home/rasen/bin:/usr/local/bin:/usr/local/sbin:/home/rasen/bin:/var/setuid-wrappers:/home/rasen/.nix-profile/bin:/home/rasen/.nix-profile/sbin:/home/rasen/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec
rasen@Larry ~ % fish
rasen@Larry ~> echo $PATH
/home/rasen/bin /var/setuid-wrappers /home/rasen/.nix-profile/bin /home/rasen/.nix-profile/sbin /home/rasen/.nix-profile/lib/kde4/libexec /nix/var/nix/profiles/default/bin /nix/var/nix/profiles/default/sbin /nix/var/nix/profiles/default/lib/kde4/libexec /run/current-system/sw/bin /run/current-system/sw/sbin /run/current-system/sw/lib/kde4/libexec
```

The issue seems to be NixOS-specific, as nixpkgs-fish works fine outside of NixOS (Gentoo).
