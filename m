From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: disable sound by default, if stateVersion >= 18.03
Date: Thu, 22 Feb 2018 19:42:28 +0000
Message-ID: <35355.c367797107@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-367797107
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree in principle, strongly against in practice:

- Breaks existing configurations.
- Headless and speakerless systems disable it anyway.
- Saves only about 2.3Mb (can be made ~828K if we separate outputs of `alsa-utils`) anyway.
