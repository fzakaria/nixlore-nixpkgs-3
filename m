From: "gzoom13" <gzoom13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio realtime error with jackdbus integration
Date: Sat, 11 Jan 2020 07:37:23 +0000
Message-ID: <15851.c573291828@nixpkgs.nixlore.dev>
In-Reply-To: <15851@nixpkgs.nixlore.dev>
References: <15851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15851#issuecomment-573291828
X-GitHub-Login: gzoom13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just the same problem with all outputs being just the same that @anderspapitto have.
```
[andrey@andrey-pc:~]$ jack_control status
--- status
stopped

[andrey@andrey-pc:~]$ jack_control start
--- start

[andrey@andrey-pc:~]$ jack_control status
--- status
started

[andrey@andrey-pc:~]$ systemctl --user status pulseaudio
● pulseaudio.service - Sound Service
   Loaded: loaded (/nix/store/7v30452hfhfvfpvnpz90f1c8zavvbp60-pulseaudio-12.2/lib/systemd/user/pulseaudio.service; indirect; vendor preset: enabled)
  Drop-In: /nix/store/1fam4xjwibj3ajngx63n6dzcl3gr9m60-user-units/pulseaudio.service.d
           └─overrides.conf
   Active: active (running) since Sat 2020-01-11 10:25:18 MSK; 4min 39s ago
 Main PID: 1987 (pulseaudio)
   CGroup: /user.slice/user-1000.slice/user@1000.service/pulseaudio.service
           ├─1987 /nix/store/7v30452hfhfvfpvnpz90f1c8zavvbp60-pulseaudio-12.2/bin/pulseaudio --daemonize=no
           └─1991 /nix/store/7v30452hfhfvfpvnpz90f1c8zavvbp60-pulseaudio-12.2/libexec/pulse/gsettings-helper

Jan 11 10:29:26 andrey-pc pulseaudio[1987]: W: [pulseaudio] module-jack-source.c: JACK error >JackClient::AcquireSelfRealTime error<
Jan 11 10:29:32 andrey-pc pulseaudio[1987]: W: [pulseaudio] module-jack-source.c: JACK error >Server is not running<
Jan 11 10:29:32 andrey-pc pulseaudio[1987]: W: [pulseaudio] module-jack-source.c: JACK error >Server is not running<
Jan 11 10:29:51 andrey-pc pulseaudio[1987]: W: [pulseaudio] module-jack-sink.c: JACK error >Cannot open PulseAudio JACK Sink client<
Jan 11 10:29:51 andrey-pc pulseaudio[1987]: W: [pulseaudio] module-jack-sink.c: JACK error >JackShmReadWritePtr1::~JackShmReadWritePtr1 - Init not done for -1, skipping unlock<
Jan 11 10:29:51 andrey-pc pulseaudio[1987]: W: [pulseaudio] module-jack-sink.c: JACK error >JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock<
Jan 11 10:29:51 andrey-pc pulseaudio[1987]: E: [pulseaudio] module-jack-sink.c: jack_client_open() failed.
Jan 11 10:29:51 andrey-pc pulseaudio[1987]: E: [pulseaudio] module.c: Failed to load module "module-jack-sink" (argument: "connect=yes channels=2"): initialization failed.
Jan 11 10:29:51 andrey-pc pulseaudio[1987]: W: [pulseaudio] module-jack-source.c: JACK error >Cannot use real-time scheduling (RR/5)(1: Operation not permitted)<
Jan 11 10:29:51 andrey-pc pulseaudio[1987]: W: [pulseaudio] module-jack-source.c: JACK error >JackClient::AcquireSelfRealTime error<

[andrey@andrey-pc:~]$ nixos-version
19.09.1686.69ed29f5f41 (Loris)

[andrey@andrey-pc:~]$ nix-env --version
nix-env (Nix) 2.3

[andrey@andrey-pc:~]$ nix-instantiate --eval '<nixpkgs>' -A lib.version
"19.09.1686.69ed29f5f41"
```
