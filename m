From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_networkmanager:_1.22.10_=E2=86=92_1.26.0?=
Date: Wed, 08 Jul 2020 12:19:04 +0000
Message-ID: <87286.rc451500819@nixpkgs.nixlore.dev>
In-Reply-To: <87286.patch.4cfaf5b7e3e5@nixpkgs.nixlore.dev>
References: <87286@nixpkgs.nixlore.dev> <87286.patch.4cfaf5b7e3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87286#discussion_r451500819
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/fix-paths.patch b/pkgs/tools/networking/network-manager/fix-paths.patch
> @@ -61,29 +61,42 @@ index 51ca46d2b..0c04cc216 100644
> [...]
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -522,7 +522,7 @@ polkit_agent_dep = dependency('polkit-agent-1', version: '>= 0.97', required : f
> + if polkit_agent_dep.found()
> + 	config_h.set_quoted('POLKIT_PACKAGE_PREFIX', polkit_agent_dep.get_pkgconfig_variable('prefix'))
> + else
> +-	config_h.set_quoted('POLKIT_PACKAGE_PREFIX', '/usr')
> ++	config_h.set_quoted('POLKIT_PACKAGE_PREFIX', '@polkit@')

Actually, looking at the use case, this is not even correct.

We need to patch https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/blob/75bc21c4cf2c54e368d665302760cfe41b1b6814/clients/common/nm-polkit-listener.c#L555 to `/run/wrappers/bin/polkit-agent-helper-1`
