From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Fri, 23 Mar 2018 05:19:07 +0000
Message-ID: <24288.c375548078@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-375548078
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch @zimbatm not all secrets are configuration and state, however. You may not want to have your system-wide config be effectively traceable by everyone -- security through obscurity does not do any good on its own, but that doesn't mean it isn't useful. You may very well want to keep source files or actual package derivations hidden from most users in a mixed public/private environment, if they are proprietary in nature.

Nix is based on the idea of 'deployment as memory management', but it is memory management as seen purely from a language or application perspective, with nothing from an OS perspective, where isolation and protection are the norm. This is perhaps an oversight.
