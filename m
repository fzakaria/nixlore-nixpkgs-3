From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xl2tpd: add the xl2tpOptions
Date: Mon, 23 Oct 2017 12:16:13 +0000
Message-ID: <30677.c338639927@nixpkgs.nixlore.dev>
In-Reply-To: <30677@nixpkgs.nixlore.dev>
References: <30677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30677#issuecomment-338639927
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So either it's a client module that lives in
  services.xl2tpd-client

Or the current module is split (like openvpn) between
  services.xl2tpd.client and
  services.xl2tpd.server

I think there are reusable config options between the server and the client,
so it may seem to be a better idea to have that under a single module.

Le 23/10/17 à 12:06, obadz a écrit:
> Yes networkmanager lives outside of nix. If you want to avoid that you'll need to do this from a module indeed.
> 
> This module was meant to configure the server side. Not sure whether client version should be another module or same module with different options. My first guess would be separate module but feel free to propose what you feel is best.
> 
> -- 
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/30677#issuecomment-338637681
