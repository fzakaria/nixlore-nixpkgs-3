From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixOS module for spice-gtk usb redirection
Date: Fri, 27 Apr 2018 20:14:07 +0000
Message-ID: <39618.c385081918@nixpkgs.nixlore.dev>
In-Reply-To: <39618@nixpkgs.nixlore.dev>
References: <39618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39618#issuecomment-385081918
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating setuid wrapper should not be needed with polkit. You just need to enable the polkit policy, which you can do by adding the polkit file to the `/var/run/current-system/sw/share/polkit-1/actions`, which is co-incidentally a side-effect of adding `spice-gtk` to `environment.systemPackages`. We could create `services.polkit.enabledActions` as an alias of `environment.systemPackages` for semantically more correct option.
