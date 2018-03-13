From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 14:17:53 +0000
Message-ID: <36881.c372680702@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372680702
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several points (disclosure: I use PulseAudio and see merits in it for a desktop user but want to keep both sides happy -- let's keep topic of whether to use it elsewhere).

* @grahamc I think this PR doesn't enforce a policy by itself because there are also non-political benefits here apart from just having no PulseAudio code in the system (see SDL and closure size cases above). Generally w.r.t. PulseAudio `hardware.pulseaudio.enable` setting shows our preferences but it's not changed -- we don't have PulseAudio enabled by default and enable it for some DEs.
* @oxij Do I understand correctly the usual behavior of software you've tested was to fall back to ALSA when PulseAudio is not available? Does it try to start it by itself if not started when using `libpulseaudio`? If not then PulseAudio's code isn't actually used much by applications when the daemon is not started and so the main benefits are closure size and sanity checks for applications, which I'm not sure worth `LD_LIBRARY_PATH` (see below);
* The PR itself won't work with multilib applications (easily fixed). This would also break FHS environments because they don't inherit host's `LD_LIBRARY_PATH` (for a good reason -- filesystem hierarchy is totally different, it's dangerous to do). Finally (and most seriously, I'm not sure we can fix that at all for this PR) this would break PulseAudio for non-NixOS (just Nix) use cases.
