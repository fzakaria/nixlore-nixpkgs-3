From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Thu, 18 May 2017 19:38:57 +0000
Message-ID: <25892.c302519504@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-302519504
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently we have fonts.fontconfig.dpi and services.xserver.dpi options. Are there any cases where they can differ? Maybe we want to drop one of them to make this uniform?

Ouch! We should drop `fonts.fontconfig.dpi` because that is not a font-specific setting. The Fontconfig files we generate can just use the DPI from `services.xserver.dpi` if that is set.
