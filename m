From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] gnuradio: 3.7.14.3 -> 3.8.0.0
Date: Thu, 06 Feb 2020 04:17:14 +0000
Message-ID: <47707.c582729134@nixpkgs.nixlore.dev>
In-Reply-To: <47707@nixpkgs.nixlore.dev>
References: <47707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47707#issuecomment-582729134
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a new push with a version bump to 3.8.0.0. Still doesn't work right due to some Qt issues. Anyone familiar with Qt packaging and dependencies?

Current symptoms, i can build and start `gnuradio-companion`, build a flow graph. Trying to bring in a Qt widget or output causes a seg fault.
```

(..gnuradio-companion-wrapped-wrapped:707): Gtk-WARNING **: 23:15:59.822: Could not find the icon 'gnuradio-grc'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
        http://icon-theme.freedesktop.org/releases
<<< Welcome to GNU Radio Companion 3.8.0.0 >>>

Block paths:
        /nix/store/lgj3w4c5bgqxksbpxr5ckngdapl7g7mb-gnuradio-3.8.0.0/share/gnuradio/grc/blocks
Warning: restarting the docstring loader (crashed while loading 'qtgui_bercurve_sink')
Warning: restarting the docstring loader (crashed while loading 'qtgui_const_sink_x')
Warning: restarting the docstring loader (crashed while loading 'qtgui_edit_box_msg')
Warning: restarting the docstring loader (crashed while loading 'qtgui_freq_sink_x')
Warning: restarting the docstring loader (crashed while loading 'qtgui_histogram_sink_x')
Warning: docstring loader crashed too often
Segmentation fault (core dumped)
```
