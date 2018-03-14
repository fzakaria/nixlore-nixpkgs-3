From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Wed, 14 Mar 2018 02:41:00 +0000
Message-ID: <36881.c372885962@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372885962
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sound servers are better for applications than directly consuming APIs of the underlying platform. It allows much more flexibility in sound output. I think we should embrace PulseAudio, allow Jack for professional real-time sound I/O, and deprecate direct use of ALSA.

Additionally, with an audio server, say PulseAudio, it is feasible to write a client in a scripting language and use it without any native code or even platform dependency (PulseAudio also runs on macOS, FreeBSD, OpenBSD, and Windows). This is a step in the right direction towards truly portable interactive applications.

OpenBSD also ships a sound server turned on by default, called `sndiod`.
