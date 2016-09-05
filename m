From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: deprecate ip-up.target
Date: Mon, 05 Sep 2016 13:57:51 +0000
Message-ID: <18319.c244753126@nixpkgs.nixlore.dev>
In-Reply-To: <18319@nixpkgs.nixlore.dev>
References: <18319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18319#issuecomment-244753126
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.

What did you mean by the dhcpcd hook? The `start ip-up.target` can obviously be removed, but the `try-restart` of ntpd is still necessary unless ntpd has suddenly learned how to detect interface changes.
