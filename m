From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.0.96.181 -> 1.1.10.546
Date: Sat, 03 Aug 2019 12:10:34 +0000
Message-ID: <65602.c517919919@nixpkgs.nixlore.dev>
In-Reply-To: <65602@nixpkgs.nixlore.dev>
References: <65602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65602#issuecomment-517919919
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe detect an available pulseaudio daemon at runtime
> 
> Please don't. There is no pulseaudio daemon running on my system, since I only use it over the network.

Good point. But what I generally meant was "do whatever the application would do to detect pulseaudio", it wouldn't necessarily need to be a check for the daemon.

> Has anyone without pulseaudio tested what happens with my patch? Did they actually drop support for plain ALSA?

I haven't tested it since I couldn't get audio working on my system with pulseaudio disabled.

The issue is that spotify doesn't officially support *anything* on linux. While there is code for alsa support in spotify, it has led to segfaults for [months](https://community.spotify.com/t5/Desktop-Linux/1-0-98-1-1-0-Crash-when-using-ALSA/td-p/4680398) now. And according to the comments in that thread that is not the first issue with alsa.

So alsa is definitely not in their test matrix (if they even test anything...) and they apparently don't care about it either. Effectively unsupported.
