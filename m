From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add options for enabling libvirtd TLS and certificates in nixos
Date: Mon, 07 Apr 2014 10:57:18 +0000
Message-ID: <2092.c39717320@nixpkgs.nixlore.dev>
In-Reply-To: <2092@nixpkgs.nixlore.dev>
References: <2092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2092#issuecomment-39717320
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @bjornfor, I'll work on this some more...

Adding assertions for the dependency between `listen` and the CA/server certificates was actually  _why_ I thought it best to have options for these rather than relying on `extraConfig` and a generic `extraArgs`. If listen is enabled without certificates, then libvirtd will fail to start. Not implementing the assertions was due to my inexperience with the correct way to do this... which I shall now fix.

The "listen_tls" comment is incorrect and needs to be amended. It was written before remembering that `listen` required altering the command args.

Regarding `/etc` ... this is a annoying issue with `virsh` (not libvirtd itself - but inter-connected). `virsh` expects the CA cert and client certs to be in a hardcoded path that AFAIK cannot be altered. So if the client certs and the CA cert need to be in these pre-determined paths, then I thought the server keys might as well be in there too. I shall update this to ensure nothing is referenced in the `nix/store` and resolve any world readable issues which is clearly poor practice.

Regarding forking ... I will experiment more with auto-starting guests but it seems you are correct that `libvirtd` takes a while to init itself before it's ready for connections. Fedora appears to have resolved this issue by patching `libvirtd` to perform an `sd_notify` callback to `systemd` when the demon is really ready. This seems like a much cleaner solution that I'll investigate.
