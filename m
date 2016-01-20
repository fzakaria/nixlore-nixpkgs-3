From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam + Pulseaudio: Failed to connect to the context. Error: Connection refused
Date: Wed, 20 Jan 2016 11:52:37 +0000
Message-ID: <12406.c173182272@nixpkgs.nixlore.dev>
In-Reply-To: <12406@nixpkgs.nixlore.dev>
References: <12406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12406#issuecomment-173182272
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some research with @abbradar we found out, that exporting `PULSE_SERVER="unix:/run/user/1000/pulse/native"` fixes my issue. This is strange because `xprop --root` already had a PULSE_SERVER variable set with this value (and the cookie but adding this to the environment variable doesn't change anything).

We will investigate the matter further, but are grateful for any input on how pulseaudio finds its sockets.
