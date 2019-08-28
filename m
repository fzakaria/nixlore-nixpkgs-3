From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Wed, 28 Aug 2019 15:09:16 +0000
Message-ID: <57608.c525789040@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#issuecomment-525789040
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim I will do that as soon as possible (I'm travelling right now).

Side question: I see you removed the `log_file "syslog"` line, presumably so that MPD logs directly to systemd's journal. MPD is also run as a user service in home-manager, so shouldn't we make it log directly to the journal in home-manager as well (removing `log_file "syslog"` in its MPD config)? This would remove the dependency on syslog, but it may still be a good thing to have.
