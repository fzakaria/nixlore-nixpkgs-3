From: "xuancong84" <xuancong84@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audio-recorder: Gstreamer-plugins not available
Date: Sun, 24 Jan 2021 07:19:19 +0000
Message-ID: <64456.c766304359@nixpkgs.nixlore.dev>
In-Reply-To: <64456@nixpkgs.nixlore.dev>
References: <64456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64456#issuecomment-766304359
X-GitHub-Login: xuancong84
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is not because audio-recorder cannot recognize Gstreamer-plugins, or Gstreamer-plugins are not installed, rather it is because Gstreamer has updated their plugins' calling format, but audio-recorder has not updated its default calling profile (see https://bugs.launchpad.net/audio-recorder/+bug/1912876).

The solutions are very simple, either:
A) modify audio-recorder source code, in media-profiles.c, change the following line:
`{"CD Quality, AAC 44KHz", "m4a", "", "audio/x-raw,rate=44100,channels=2 ! avenc_aac compliance=-2 ! avmux_mp4"}`
into:
`{"CD Quality, AAC 44KHz", "m4a", "", "audio/x-raw,rate=44100,channels=2 ! avenc_aac ! mp4mux"}`
and recompile audio-recorder, or

B) change audio-recorder settings, in "Additional settings" => "recording commands" => "AAC ...",
change the command from:
`"audio/x-raw,rate=44100,channels=2 ! avenc_aac compliance=-2 ! avmux_mp4"`
to:
`"audio/x-raw,rate=44100,channels=2 ! avenc_aac ! mp4mux"`
Since audio-recorder saves profile settings in _dconf_ registry, these settings persist even if you upgrade audio-recorder or uninstall/reinstall it.
