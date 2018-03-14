From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Wed, 14 Mar 2018 03:32:28 +0000
Message-ID: <36881.c372893702@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372893702
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libcardiacarrest doesn't talk to ALSA either, it only liberates you from the requirement to talk to PulseAudio. See the first sentence in the OP.

I understand that, but it results in the app using ALSA directly.

What I mean is, your diff adds `libpulse` to `environment.sessionVariables.LD_LIBRARY_PATH`. Why not just do it vice versa and add `libcardiacarrest` there, if you don't want to use `libpulse`?
