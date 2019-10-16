From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-extensions: fix insiders build
Date: Wed, 16 Oct 2019 21:05:52 +0000
Message-ID: <71251.c542891622@nixpkgs.nixlore.dev>
In-Reply-To: <71251@nixpkgs.nixlore.dev>
References: <71251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71251#issuecomment-542891622
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>Strange. Have you tried with the current Insiders build, and made sure you're actually passing extensions? It's not immediately obvious to me why others wouldn't hit this except for a lack of trying it.</s>
The issue probably lies with not overriding the vscode passed to the extensions' derivations as well, the necessity of which is not very obvious. I don't tend to use overlays, which is why that was an issue for me.
