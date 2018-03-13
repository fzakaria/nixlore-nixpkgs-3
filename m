From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 14:59:48 +0000
Message-ID: <36881.c372695698@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372695698
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't about _enforcing_ policy, but this is _setting_ a policy. The default configuration expresses default policies and positions of the Nixpkgs community and group:

 - unfree software being disabled by default is a policy that signals we don't care for unfree software, but aren't hard-lined against it.
 - almost all the services disabled by default is a policy that we believe in a fairly minimal base

Changing `libpulseaudio` to _not_ `libpulseaudio` by default _is_ setting policy. You can see this attempt to set this policy over and over again, as it is [@oxij's favorite axe to grind](https://github.com/NixOS/nixpkgs/search?p=2&q=pulseaudio+involves%3Aoxij&type=Issues&utf8=%E2%9C%93). We have literally been [accused of being part of the Stasi](https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-367564855) and have had some PulseAudio-related PRs compared to the [systematic extermination of Jewish people](https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-367500079).

>  - users that don't run PulseAudio daemon and don't want to even
>    link against `libpulseaudio-vanilla` for ethical, religious,
>    and/or security reasons don't need to make any overrides and
>    benefit from hydra cache, 

By the same token of not _enforcing_ policy,  users that don't run PulseAudio daemon and don't want to even link against `libpulseaudio-vanilla` for ethical, religious, and/or security reasons can simply add the following to their packageOverrides: `libpulseaudio = libcardiacarrest`.

To be clear, I'm a strong :-1: on this change and similar attempts to change our currently PulseAudio-supportive policy without an explicit move by the community to accept this as a goal.
