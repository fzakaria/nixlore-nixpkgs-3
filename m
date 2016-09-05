From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: write our hostname to /etc/hosts
Date: Mon, 05 Sep 2016 08:41:51 +0000
Message-ID: <18183.c244691209@nixpkgs.nixlore.dev>
In-Reply-To: <18183@nixpkgs.nixlore.dev>
References: <18183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18183#issuecomment-244691209
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if `networking.hostName` is intended to be a fully qualified name. Isn't that what `networking.domain` is for?

In any case, the workaround would completely break nss_myhostname for everybody (since `/etc/hosts` takes precedence), so that's not a good idea.
