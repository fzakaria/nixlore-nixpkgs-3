From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: 1.2.2 -> 1.3.0
Date: Thu, 06 Feb 2020 17:54:05 +0000
Message-ID: <79362.c583029334@nixpkgs.nixlore.dev>
In-Reply-To: <79362@nixpkgs.nixlore.dev>
References: <79362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79362#issuecomment-583029334
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this version bump will require some updates in the `services.tlp` module as well. From the changelog:

> New configuration scheme:
>   - /etc/default/tlp is replaced by /etc/tlp.conf
>   - Settings are read in the following order:
>       1. Intrinsic defaults
>       2. /etc/tlp.d/*.conf - Drop-in customization snippets
>       3. /etc/tlp.conf     - User configuration
>     In case of identical parameters, the last occurence has precedence
>   - Parse config files instead of sourcing --> no more shell expansion
