From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Start session D-Bus daemon via systemd user units
Date: Tue, 06 Sep 2016 02:56:41 +0000
Message-ID: <18222.c244838677@nixpkgs.nixlore.dev>
In-Reply-To: <18222@nixpkgs.nixlore.dev>
References: <18222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18222#issuecomment-244838677
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Offhand pulseaudio and mpd can make use of it. 

There is some work being done to have the graphical sessions started using systemd targets. Once that lands, we should be able to have separate targets for graphical and console logins, which would allow us to make dbus run only in graphical if needed.

Another option (which I haven't tested), is to only enable `dbus.socket`. Then the X startup scripts need to be changed to check for the presence only of the relevant environment variable and the actual dbus service will be run on-demand. 

Would that work better for you @lethalman ?
