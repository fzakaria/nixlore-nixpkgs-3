From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager-applet: re-do schema generation
Date: Tue, 17 Dec 2013 10:28:31 +0000
Message-ID: <1391.c30740203@nixpkgs.nixlore.dev>
In-Reply-To: <1391@nixpkgs.nixlore.dev>
References: <1391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1391#issuecomment-30740203
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

don't apply yet. the issue is a bit deeper than that. 

i now get a collision:
building path(s) `/nix/store/i171cakbqz8a2rr98pi84z2gan4dmmxd-user-environment'
collision between`/nix/store/mnr99pk7xa35dngrc4psh5kb1qq7f9h5-network-manager-applet-0.9.8.4/share/glib-2.0/schemas/gschemas.compiled' and `/nix/store/7zsxr8n0qifnnsfaqqza8rq1xk87ncm0-evince-3.6.1/share/glib-2.0/schemas/gschemas.compiled'; use`nix-env --set-flag priority NUMBER PKGNAME' to change the priority of one of the conflicting packages
builder for `/nix/store/iixa4ja5w6nf7sak8lhm75rn1cnnwf7x-user-environment.drv' failed with exit code 255
error: build of`/nix/store/iixa4ja5w6nf7sak8lhm75rn1cnnwf7x-user-environment.drv' failed

how can i switch off linking the schemas in the environment?? it is not necessary, as both apps evince and nm-applet are wrapped with an appropriate setting of XDG_DATA_DIRS anyway.
