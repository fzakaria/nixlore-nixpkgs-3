From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseaudio: enable if sound is enabled
Date: Sat, 29 Apr 2017 17:36:10 +0000
Message-ID: <25077.c298183017@nixpkgs.nixlore.dev>
In-Reply-To: <25077@nixpkgs.nixlore.dev>
References: <25077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25077#issuecomment-298183017
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your patch basically says "to have sound you should use pulseaudio by
default". This is incorrect.

Firstly, nixpkgs uses `nixpkgs.config.pulseaudio` option in most places
to decide whenever pulseaudio should be used by default. The correct way
to implement your desired behavior is to set `nixpkgs.config.pulseaudio
= true;` when `hardware.pulseaudio` is enabled.

Current implementation just forces everyone to run another Poettering
invention by default. No, thank you.

Secondly, you don't even need to run PulseAudio to have PulseAudio-only
programs (f*ck those, btw) work as witnessed by
https://github.com/i-rinat/apulse
