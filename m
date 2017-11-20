From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: fix rpfilter blocking dhcp offers when no ip was bound yet
Date: Mon, 20 Nov 2017 06:07:40 +0000
Message-ID: <31839.c345600300@nixpkgs.nixlore.dev>
In-Reply-To: <31839@nixpkgs.nixlore.dev>
References: <31839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31839#issuecomment-345600300
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot replicate the first OFFER being dropped with `checkReversePath = false`.
It should match the `-m conntrack --ctstate RELATED,ESTABLISHED` rule and thus be accepted.
With some extra logging that logs every drop (not just tcp rejections) I do not get drops while activating an interface.
