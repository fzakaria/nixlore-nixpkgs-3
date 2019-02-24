From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl tests fail on one machine but work on another
Date: Sun, 24 Feb 2019 14:43:59 +0000
Message-ID: <55945.c466783091@nixpkgs.nixlore.dev>
In-Reply-To: <55945@nixpkgs.nixlore.dev>
References: <55945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-466783091
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild --upgrade` is non-deterministic by design – it is meant as a helper for users that do not require reproducibility. It updates channels before rebuilding and you do not have much control over it – it probably upgraded to some channel revision that was broken and now it upgraded to a fixed one. If you want reproducibility, you need to update channels separately – that way you can see what channel you are using – or even better, call maintain nixpkgs revision manually (e.g. by passing `-I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/19eedaf867d.tar.gz`).
