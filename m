From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us can't change pulseaudio sinks
Date: Sat, 26 Dec 2020 00:25:28 +0000
Message-ID: <80042.c751303152@nixpkgs.nixlore.dev>
In-Reply-To: <80042@nixpkgs.nixlore.dev>
References: <80042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80042#issuecomment-751303152
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrt using a monitor (which Zoom doesn't allow by default), a workaround is creating a virtual source with `module-remap-source`:
```
pactl load-module module-remap-source source_name=Remap-Source master=Virtual-Speaker.monitor
```
