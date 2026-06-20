From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Sat, 20 Jun 2026 05:26:25 +0000
Message-ID: <487497.c4756591433@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-4756591433
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260620052625.eNvgSDckdHoihzlVYT3Har6hpQVzeNmAWtAJFxfycTs@z>

I think we're trying to solve the wrong problem here, and getting some pretty nasty cyclic dependencies as a result, resolved by overriding in and out which depends on which. In systemd's case, or indeed any cryptsetup plugins' case, the dependency on cryptsetup is unavoidable, because it *must* depend on cryptsetup for the headers to build the plugins against. But cryptsetup doesn't depend on the systemd plugins at all, and specially choosing these plugins as the ones that we're willing to rebuild cryptsetup for is problematic. It's made even more convoluted by the fact that we must *also* mess with how `systemd-cryptsetup` and `systemd-cryptenroll` are built to get them to see systemd's plugins.

I think we need to just actually support cryptsetup plugins. And not just because it would make the systemd ones less of a pain, but also because [we're not going to be supporting bespoke key acquisition methods anymore if we can help it](https://discourse.nixos.org/t/where-to-go-from-boot-initrd-luks-gpgsupport/77294/3), and cryptsetup plugins are the right way for people to implement alternatives externally (well, that or systemd-creds or crypttab socket key files, but plugins would be nice to support).

Overall my point is just that having to build  `systemd-cryptsetup` and rebuild `cryptsetup` with specific builtin support for just systemd's plugins is much worse than trying to find a way to just apply plugins at a later point. Something like that would both simplify the cyclic dependencies here as well as better support arbitrary other plugins. One pretty normal option in nixpkgs would be something like `cryptsetup.withPlugins [ ... ]`, but that doesn't help getting those plugins used by `systemd-cryptsetup` / `systemd-cryptenroll`, or of course any other application that just links against `libcryptsetup`. For pcscd, we just [put the plugins in the systemd service's environment](https://github.com/NixOS/nixpkgs/blob/d54bf2afa2e348f240f771da12ac355c37555518/nixos/modules/services/hardware/pcscd.nix#L115), but that's not really applicable in this case since we want more than just `systemd-cryptsetup@.service` to work.

I'm not sure. I am quite convinced that what we actually want is some kind of proper support for arbitrary plugins, with arbitrary applications linking `libcryptsetup`. But I don't know what kind of shape that should take.
