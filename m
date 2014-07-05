From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd-sysusers
Date: Sat, 05 Jul 2014 23:24:37 +0000
Message-ID: <3191.c48098907@nixpkgs.nixlore.dev>
In-Reply-To: <3191@nixpkgs.nixlore.dev>
References: <3191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3191#issuecomment-48098907
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that systemd-sysusers is limited to configuring password-less disabled-login users; so if /etc is readonly (#3192) we will need to use an alternate method of configuration for other (normal) users, e.g. https://github.com/aperezdc/nss-altfiles.
