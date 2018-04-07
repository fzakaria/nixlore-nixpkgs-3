From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer: Plugins are not found
Date: Sat, 07 Apr 2018 04:43:42 +0000
Message-ID: <10559.c379431981@nixpkgs.nixlore.dev>
In-Reply-To: <10559@nixpkgs.nixlore.dev>
References: <10559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10559#issuecomment-379431981
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Similar thing here, 18.03.~~

~~I want to use mopidy with pulseaudio. The usual way of doing this is to put something like:~~
```
[Audio]
sink=pulsesink
```
~~in the mopidy configuration.~~

~~This gives me the following errors (from the service journal):~~
```
Apr 07 00:19:02 specere mopidy[20142]: WARNING  Found fatal audio configuration errors:
Apr 07 00:19:02 specere mopidy[20142]: WARNING    audio/sink unknown config key.
```

~~pulsesink is included in the pulseaudio gstreamer plugin, [which appears in the gst-plugins-good list here](https://gstreamer.freedesktop.org/data/doc/gstreamer/head/gst-plugins-good-plugins/html/).
gst-plugins-good is a buildInput of mopidy.~~

~~This behavior seems broken.~~

EDIT: The problem was that the config key needs to be output, not sink -- and that I need to get more sleep.
