From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restart nscd (if running) when interface comes up
Date: Mon, 24 Feb 2014 17:01:00 +0000
Message-ID: <1814.c35908325@nixpkgs.nixlore.dev>
In-Reply-To: <1814@nixpkgs.nixlore.dev>
References: <1814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1814#issuecomment-35908325
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An even better fix is to make NetworkManager use openresolv like the rest of NixOS. Openresolv already has a hook that restarts nscd (see /etc/resolvconf.conf).
