From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: fix predictable interface names in initrd
Date: Mon, 10 Feb 2020 01:04:38 +0000
Message-ID: <79532.c583918169@nixpkgs.nixlore.dev>
In-Reply-To: <79532@nixpkgs.nixlore.dev>
References: <79532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79532#issuecomment-583918169
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be possible to run dhcp clients at later stages, even when interfaces are not put down.
@fpletz can you elaborate on "ensures that the interfaces are unconfigured before switching to stage 2"?

I propose introduce killing dropbear in a separate PR (as it's unrelated), and probably useful even when not downing interfaces.
