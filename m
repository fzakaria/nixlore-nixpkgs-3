From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Failed to initialize a valid firewall backend
Date: Fri, 27 Dec 2019 19:33:37 +0000
Message-ID: <75878.c569331811@nixpkgs.nixlore.dev>
In-Reply-To: <75878@nixpkgs.nixlore.dev>
References: <75878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75878#issuecomment-569331811
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that providing an `EBTABLES_PATH` to the right `ebtables-legacy` binary in the derivation allows my VMs to work again. I tested in a overlay I maintain, from which a minimal (untested) extract to work around the issue until someone has time to come up with a more correct patch to submit upstream is:
```
self: super:
{
  # Patch libvirt to use ebtables-legacy
  libvirt = if super.libvirt.version <= "5.4.0" && super.ebtables.version > "2.0.10-4"
    then
      super.libvirt.overrideAttrs (oldAttrs: rec {
        EBTABLES_PATH="${self.ebtables}/bin/ebtables-legacy";
      })
    else super.libvirt;
}
```
