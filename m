From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scilab-bin plot() function fails with Java Exception
Date: Tue, 24 Oct 2023 14:25:34 +0000
Message-ID: <51173.c1777332096@nixpkgs.nixlore.dev>
In-Reply-To: <51173@nixpkgs.nixlore.dev>
References: <51173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51173#issuecomment-1777332096
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news on this? Running on an Intel `iris` GPU - I am not encountering #70319 , however the fixes by @alexeymuranov don't work.

I found some documentation at https://help.scilab.org/usecanvas , see § Technical Aspects : "[...] Intel: This is the big drawback of using the pbuffer. There is currently no support of pbuffer by any official Intel drivers under Linux. [...]" . This imho means that software rendering must be used on these GPUs, however I don't know how to specify the xorg / xwayland configuration to choose a software-only mesa driver (eg. vesa / gallium).

Any help or recommendations?
