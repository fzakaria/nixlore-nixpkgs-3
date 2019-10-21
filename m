From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS: regular problems again (unknown/captive APs)
Date: Mon, 21 Oct 2019 13:39:34 +0000
Message-ID: <63754.c544519254@nixpkgs.nixlore.dev>
In-Reply-To: <63754@nixpkgs.nixlore.dev>
References: <63754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63754#issuecomment-544519254
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into this also, particularly anytime my wifi drops and reconnects, Firefox continues to insist that I'm offline until I restart it. Chrome handles the transition fine.

> I very strongly suspect that edns is the culprit.

FWIW, I use NetworkManager and resolveconf and I'm running with `networking.resolvconf.dnsExtensionMechanism = false;`, but it's possible firefox has its own edns thing internally?

Switching to DNS over HTTPS in Firefox didn't help either.
