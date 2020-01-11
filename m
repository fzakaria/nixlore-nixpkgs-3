From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser*, tor-browser-bundle: remove
Date: Sat, 11 Jan 2020 08:25:49 +0000
Message-ID: <77452.c573295297@nixpkgs.nixlore.dev>
In-Reply-To: <77452@nixpkgs.nixlore.dev>
References: <77452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77452#issuecomment-573295297
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I don't think there's any pressure to revert immediately. For 19.09, derivations are marked as insecure, and users are directed to `tor-browser-bundle-bin`.

`tor-browser-bundle` currently is vulnerable to at least `CVE-2019-17026`, and based on an unsupported firefox version. I wouldn't advertise it as "the only sane web browser setup there currently is" (because of the vulnerabilities), advise against using it for online browsing, and would feel much more comfortable if people would use `tor-browser-bundle-bin`.

I appreciate the effort you and the SLNOS community took into packaging tor-browser from source, but at least for nixpkgs, maintaining all the different flavours in the firefox expression has become a huge maintenance burden, especially if we're talking about keeping extra switches for versions already out of support of firefox by itself.
If people really need to use these old unsupported versions for some obscure reasons (like needing support for some never-updated plugins) we should defer to an older nixpkgs channel.

As far as Tor Browser is concerned, I'd also like if we'd be able to provide a self-built Tor Browser. However, apart from the fact this needs to be done with a lot of caution, it should be based on a currently supported firefox version, maybe simply a set of patches on top. As you said by yourself, given the current SLNOS tor-browser maintainer kinda resigned, I don't feel like this should be introduced before these issues have been adressed.
