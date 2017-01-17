From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Tue, 17 Jan 2017 07:26:42 +0000
Message-ID: <21734.c273040835@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-273040835
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, fair point. I tried it and thought it wasn't adding nix-prefetch-scripts to $PATH properly, but that's because I wasn't using  _propagated_buildinputs. I'm using buildPythonApplication now.

`nix-prefetch-and-update` sounds a bit odd to me - I see the main thing it does as prefetching, the updating is just a side effect (unlike the other prefetchers, it actually gives you a means to import the fetched result directly instead of printing information to the console).
