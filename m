From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] linux: translate kernel config to structured config
Date: Tue, 29 May 2018 09:00:35 +0000
Message-ID: <12158.c392704724@nixpkgs.nixlore.dev>
In-Reply-To: <12158@nixpkgs.nixlore.dev>
References: <12158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12158#issuecomment-392704724
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While looking at https://github.com/NixOS/nixpkgs/issues/41103, I am not fond of the "features" system which seems like an unnecessary abstraction as people/systems fiddling with the kernel will be very specific IMO.

Some questions on how to fit this with the current system:
- how to merge with an extraConfig ? there should be some rules like yes wins over no 
- right now when a setting is set to "m" or "y" it is not overriden by preferBuiltin or autoModules. I would like to have the possibility to ultimately override every ("y" or "m") , i.e., override the "y" as "m" and vice/versa.

I might tackle this since kernel building is still painful, I've started annotating packages I use with some of their required kernel config (bcc/mininet/openvswitch...)
