From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpd: add option to run as a systemd user service
Date: Wed, 21 Sep 2022 21:52:02 +0000
Message-ID: <41772.c1254264648@nixpkgs.nixlore.dev>
In-Reply-To: <41772@nixpkgs.nixlore.dev>
References: <41772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41772#issuecomment-1254264648
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative could be to let it talk to pulseaudio over the network. In the past I have used a config in mpd like

`      audio_output {
              type            "pulse"
              name            "pulseaudio"
              server          "127.0.0.1"
      }`
and then some config in /etc/pulse/default.pa to allow this access.
