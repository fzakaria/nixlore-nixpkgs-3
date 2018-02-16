From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: no pulseaudio by default
Date: Fri, 16 Feb 2018 15:33:11 +0000
Message-ID: <35041.c366268246@nixpkgs.nixlore.dev>
In-Reply-To: <35041@nixpkgs.nixlore.dev>
References: <35041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35041#issuecomment-366268246
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 @gebner. Build-time variability is something we want to avoid since it results in either (a) end users having to build loads of stuff locally or (b) combinatorial explosions of what hydra has to build. This is why nixpkgs.config is avoided in most of nixpkgs. Applications built against pulseaudio can still run without pulseaudio if they have alsa support. If they don't have alsa support they weren't going to produce sound without pulse anyway.
