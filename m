From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-vdagent module: start in foreground so logs are visible
Date: Thu, 02 Nov 2017 20:42:44 +0000
Message-ID: <28921.c341551959@nixpkgs.nixlore.dev>
In-Reply-To: <28921@nixpkgs.nixlore.dev>
References: <28921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28921#issuecomment-341551959
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spice-vdagent` uses forking for readiness, so this change is not appropriate. It logs using `syslog(3)` under identity `"spice-vdagentd"`, which should be captured by journald.
