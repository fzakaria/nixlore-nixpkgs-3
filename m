From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: firefox: enable pulseaudio by default in wrapper
Date: Wed, 07 Feb 2018 23:01:58 +0000
Message-ID: <24012.c363941094@nixpkgs.nixlore.dev>
In-Reply-To: <24012@nixpkgs.nixlore.dev>
References: <24012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24012#issuecomment-363941094
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ALSA backend is enabled, but it still seems useful to include pulseaudio in the wrapper by default?

* ALSA will still work if user does not use pulseaudio
* Worries about closure size can be addressed by users with `config.pulseaudio = false`, which they need to set anyway since firefox has dependencies that pull it along anyway/by default[1].
* Users on other distributions that default to pulseaudio don't have to discover magical config options to get things working (#34712)

I haven't tested the first point-- but unless that's false (?) then ... can we default to this being enabled for usability's sake?

FWIW a NixOS system with pulseaudio enabled does not necessarily have "config.pulseaudio" set one way or the other.

[1]
```
$ nix why-depends -f . firefox libpulseaudio --all
/nix/store/6sblfm52hkvzr2b4fp8y5bn8fvj2j6ag-firefox-58.0.1
╠═══bin/firefox: …D_LIBRARY_PATH:+':'}'/nix/store/07gd5ls8bbqz4kkmb5rycvn9cayzqmdh-ffmpeg-3.4.1/lib:/nix/store/22h…
║   => /nix/store/07gd5ls8bbqz4kkmb5rycvn9cayzqmdh-ffmpeg-3.4.1
║   ╠═══lib/libavdevice.so.57.10.100: …mdh-ffmpeg-3.4.1/lib:/nix/store/mkcv47viwcy654wgdckja0mkxxvpjs9g-libpulseaudio-11.0/lib:/nix/sto…
║   ║   => /nix/store/mkcv47viwcy654wgdckja0mkxxvpjs9g-libpulseaudio-11.0
║   ╚═══lib/libavdevice.so.57.10.100: ….6.libavdevice.so.57./nix/store/mgwv5454g23gh11hcmzc9v7jfh1prwgk-SDL2-2.0.7/lib:/nix/store/07gd5…
║       => /nix/store/mgwv5454g23gh11hcmzc9v7jfh1prwgk-SDL2-2.0.7
║       ╚═══lib/libSDL2-2.0.so.0.7.0: …x-alsa-lib-1.1.5/lib:/nix/store/mkcv47viwcy654wgdckja0mkxxvpjs9g-libpulseaudio-11.0/lib:/nix/sto…
║           lib/libSDL2.la: …5/lib/libasound.la -L/nix/store/mkcv47viwcy654wgdckja0mkxxvpjs9g-libpulseaudio-11.0/lib /nix/sto…
║           => /nix/store/mkcv47viwcy654wgdckja0mkxxvpjs9g-libpulseaudio-11.0
╚═══bin/firefox: …K_PATH${GTK_PATH:+:}'/nix/store/xflgnag4wwc2s0w4chsaggxrf62dc0d1-libcanberra-0.30/lib/gtk-2.0/'.…
    => /nix/store/xflgnag4wwc2s0w4chsaggxrf62dc0d1-libcanberra-0.30
    ╚═══lib/libcanberra-0.30/libcanberra-pulse.la: ….dependency_libs=' -L/nix/store/mkcv47viwcy654wgdckja0mkxxvpjs9g-libpulseaudio-11.0/lib /nix/sto…
        lib/libcanberra-0.30/libcanberra-pulse.so: …libcanberra-pulse.so./nix/store/mkcv47viwcy654wgdckja0mkxxvpjs9g-libpulseaudio-11.0/lib:/nix/sto…
        => /nix/store/mkcv47viwcy654wgdckja0mkxxvpjs9g-libpulseaudio-11.0
```
