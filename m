From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Set --confloaddir=/etc/mpv
Date: Thu, 21 Apr 2016 21:58:03 +0000
Message-ID: <14859.c213128948@nixpkgs.nixlore.dev>
In-Reply-To: <14859@nixpkgs.nixlore.dev>
References: <14859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14859#issuecomment-213128948
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra : Good catch! On testing that - yes, it does. What's the best way to fix this? I think ideally NixOS would link the default version of that file into /etc/mpv (given mpv presence and unless overridden). All the examples I've found that do this sort of thing seem to be under nixos/modules/programs/.
Is the right thing to do here to offer a config.programs.mpv.enable option to both select mpv and link the default for this config file (unless overridden by config.programs.mpv.encoding_profiles or so) into /etc/mpv?

@AndersonTorres : I'm not sure I understand your question. This change should not introduce any build impurities. --confloaddir is used (only) to hardcode the global mpv config directory into the produced mpv binary; it does not affect the build aside from that. (if not set, this value defaults to that of --prefix, which does affect the build in other ways but is not modified by this change).
