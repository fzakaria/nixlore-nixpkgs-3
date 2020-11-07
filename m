From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use Pipewire to replace PulseAudio?
Date: Sat, 07 Nov 2020 01:45:47 +0000
Message-ID: <88596.c723371477@nixpkgs.nixlore.dev>
In-Reply-To: <88596@nixpkgs.nixlore.dev>
References: <88596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88596#issuecomment-723371477
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I'm understanding, the solution you want depends on the upstream to support it, stemming from the fact that you are redirecting the ALSA output to Pulseaudio, which Pipewire does not have full compatibility with. If you're trying to mainly use Pipewire, I would recommend redirecting the output to Pipewire and using the library shims to run Pulseaudio/Jack applications, or manually executing workarounds for the applications (probably something like `PIPEWIRE_PROPS`) to force a sink to become available and direct it's input/output to your capture output or audio output.
