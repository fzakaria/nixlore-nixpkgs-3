From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.plugins: add custom builder
Date: Tue, 29 Sep 2015 08:52:22 +0000
Message-ID: <10125.c143992991@nixpkgs.nixlore.dev>
In-Reply-To: <10125@nixpkgs.nixlore.dev>
References: <10125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10125#issuecomment-143992991
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee: Hm, it might reduce some duplication, but the diff is +43/-26 lines. Is it worth it?

I'm not too familiar with custom builders, but isn't it slightly odd to define a custom builder and then use genericBuild in it?

Isn't there another way to share code? Maybe factoring out the common stuff in a nix string, and refer to that in both (nix) build functions?
