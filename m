From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move from GitHub long-term
Date: Fri, 08 Jun 2018 22:27:37 +0000
Message-ID: <41448.c395909032@nixpkgs.nixlore.dev>
In-Reply-To: <41448@nixpkgs.nixlore.dev>
References: <41448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41448#issuecomment-395909032
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp you are too serious.

---
Off topic.

ALSA...

What a fun a complex ALSA setup, overcome ALSA, soundcard bugs, learning ALSA configuration language and all it's quirks, buggillion special files, abstractions and identifiers, when all that somehow does not allows you to do what you need. A couple of mixers, couple of audio devices I/O.

ALSA fully embraces racing condition chaos. Did you in good-old-days ever suddenly had audio appeared on your video card, or on PA system, and not on headphones? Some process sound stream took-up full audio device? And every boot your audio hardware system is a material of the theory of combinatorics, and you configuration works differently every boot. Every sound device has 3-5 identifiers. And ALSA does not allow you to use that identifiers in the config. In ALSA it is not possible to tie a config to particular sound card, by design. You need to adjust device-type priority to somehow align initialization boot of cards (and they have a random boot timeout), so they would maybe receive needed IDs consecutively. Maybe discard some modules, and load them afterward the startup. And ALSA sometimes does not respect that prioritization due to different factors. And now try to work on a setup with two similar sound cards...

For professional work there is JACK. Since it works above ALSA - JACK also has some part of ALSA fun.

PulseAudio is a great simple abstraction, mixer and networking layer (and no-one never somehow leverages last) and it makes life simple for you. It works in standard cases. It tries to overcome ALSA entropy.

---

And we talk here, and wait on articles and experiences of other communities.

Dolstra already said what we do currently.

Yes, [Discource.](https://discourse.nixos.org/t/github-was-purchased-by-microsoft/313)
