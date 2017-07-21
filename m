From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd: fails to launch containers
Date: Fri, 21 Jul 2017 10:52:11 +0000
Message-ID: <25280.c316971140@nixpkgs.nixlore.dev>
In-Reply-To: <25280@nixpkgs.nixlore.dev>
References: <25280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25280#issuecomment-316971140
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would love to, but I don't have much free time right now; salvaging what looks relevant from my configuration.nix gives me
```nix
security.apparmor = {
  enable = true;
  profiles = [
    "${pkgs.lxc}/etc/apparmor.d/usr.bin.lxc-start" 
    "${pkgs.lxc}/etc/apparmor.d/lxc-containers"
  ];
  packages = [ pkgs.lxc ];
}
```

EDIT: fixed typo in code `lxc-star` -> `lxc-start`
