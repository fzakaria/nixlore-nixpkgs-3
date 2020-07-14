From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_networkmanager:_1.22.10_=E2=86=92_1.26.0?=
Date: Tue, 14 Jul 2020 11:37:25 +0000
Message-ID: <87286.rc454293031@nixpkgs.nixlore.dev>
In-Reply-To: <87286.rc451500819@nixpkgs.nixlore.dev>
References: <87286@nixpkgs.nixlore.dev> <87286.rc451500819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87286#discussion_r454293031
X-GitHub-Login: worldofpeace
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

Exactly, will fix.
