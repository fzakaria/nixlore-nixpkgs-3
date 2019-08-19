From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.pulseaudio.enable conflicts with sound.mediaKeys.enable
Date: Mon, 19 Aug 2019 17:15:49 +0000
Message-ID: <66854.c522671409@nixpkgs.nixlore.dev>
In-Reply-To: <66854@nixpkgs.nixlore.dev>
References: <66854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66854#issuecomment-522671409
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `mediaKeys` use system-wide daemon to change system-wide volume, and PulseAudio doesn't work like that - it has user instances and changing volume has any sense only in environment with running PulseAudio. I don't think it can be fixed - rather we need to document it.
