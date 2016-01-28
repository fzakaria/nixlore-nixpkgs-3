From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos systemPackages: rework default outputs
Date: Thu, 28 Jan 2016 18:17:45 +0000
Message-ID: <12653.c176317516@nixpkgs.nixlore.dev>
In-Reply-To: <12653@nixpkgs.nixlore.dev>
References: <12653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12653#issuecomment-176317516
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, string references are the largest problem here, as that's a "simple path" usage mostly used by devs. Of course, now that we can override conversion to strings, it is possible to hack around that, but I'm still leaning to make the "simple path" refer to a `buildEnv` of all outputs &ndash; that seems a nice backward-compatible layer suitable for both devs and users.
