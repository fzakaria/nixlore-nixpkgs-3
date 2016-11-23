From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bidirectional container access
Date: Wed, 23 Nov 2016 18:45:54 +0000
Message-ID: <16754.c262599404@nixpkgs.nixlore.dev>
In-Reply-To: <16754@nixpkgs.nixlore.dev>
References: <16754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16754#issuecomment-262599404
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think nss-mymachines simply doesn't work on NixOS (and I don't know why). The above workaround with `services.resolved.enable` is related to nss-resolve.

And actual answer to my question is in https://github.com/systemd/systemd/issues/3308#issuecomment-220606075 + proper `resolved` enabled on both sides.
It still needs to be implemented. Unfortunately, this requires bypassing most of container creation logic...
