From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: automatically download virtualbox oracle extpack if allowUnfree = true
Date: Wed, 18 Jul 2018 22:38:26 +0000
Message-ID: <34796.c406095992@nixpkgs.nixlore.dev>
In-Reply-To: <34796@nixpkgs.nixlore.dev>
References: <34796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34796#issuecomment-406095992
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, `VBoxExtPackHelperApp install` simply extracts the oracle extpack to `$out/(share/|libexec/)virtualbox/ExtensionPacks: Oracle_VM_VirtualBox_Extension_Pack` (depending on whether hardening is enabled or not):

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/virtualbox/default.nix#L180

However, there seems to be `Oracle_VBoxDTrace_Extension_Pack` in there, too (and we want to keep that extpack intact - so we can't just point it to another location.

In general, that extension path seems to be a concatenation of `RTPathAppPrivateArch` and `VBOX_EXTPACK_INSTALL_DIR` (`"ExtensionPacks"`) - so only one hardcoded path baked into the binary and no logic to look in multiple directories, requiring that extpack to be an input of virtualbox and then triggering rebuilds of virtualbox with unfree extpacks being enabled.

I'm not sure what's the best way to fix that properly - a patch allowing to pass the extpack path as environment variable, and adding a wrapper package in front of virtualbox might help.
In case extpacks would change, we'd then only need to rebuild the wrapper, not whole virtualbox.

Most likely we then also want to move extpacks and tools like `VBoxExtPackHelperApp` into separate outputs, to clean that up a bit.

@xeji, what are your thoughts on that?
