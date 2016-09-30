From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx with enableACME+forceSSL don't work when basicAuth is set
Date: Fri, 30 Sep 2016 21:22:12 +0000
Message-ID: <19105.c250855400@nixpkgs.nixlore.dev>
In-Reply-To: <19105@nixpkgs.nixlore.dev>
References: <19105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19105#issuecomment-250855400
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeuX Hmm, I've built a small testcase to reproduce this, but it worked for me.

 After looking through the code I found that we in fact disable basic auth, so this should work: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix#L124

Let's invest some more next week at the office.
