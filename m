From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] nixos/libinput: apply options to all device types
Date: Thu, 21 Nov 2019 09:24:28 +0000
Message-ID: <73785.c556995209@nixpkgs.nixlore.dev>
In-Reply-To: <73785@nixpkgs.nixlore.dev>
References: <73785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73785#issuecomment-556995209
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This stops libinput from being set as the driver for all touchpads, so I think we'd need to split that part into a new InputClass section.

I don't think this should go to 19.09 though, since as you said it changes existing behaviour and configuring mice using libinput is possible on 19.09 using services.xserver.inputClassSections.
