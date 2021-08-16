From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd: impossible to add hooks
Date: Mon, 16 Aug 2021 09:45:20 +0000
Message-ID: <51152.c899374407@nixpkgs.nixlore.dev>
In-Reply-To: <51152@nixpkgs.nixlore.dev>
References: <51152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51152#issuecomment-899374407
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I resort to [symlinking the appropriate directory](https://github.com/lourkeur/config/blob/main/profiles/daemons/libvirt/default.nix) and [making my hooks with `environment.etc`](https://github.com/lourkeur/config/blob/679ff4b984b5f175f57834314d45e478e0226ed8/hosts/quark/default.nix#L21).
```
system.activationScripts.libvirt-hooks.text = ''
    ln -Tfs /etc/libvirt/hooks /var/lib/libvirt/hooks
  '';
```

There's a very specific reason sysconfdir is overriden for libvirt in 5ecaaf1ba8041e331c6bdf5c89985861d2a01619 and it looks hard to untangle. That might be worth a note in either the NixOS or Nixpkgs manuals...
