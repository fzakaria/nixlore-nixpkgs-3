From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scanning with hplip and hplip commands seem broken in nixos-unstable
Date: Sat, 02 May 2020 11:48:39 +0000
Message-ID: <86048.c622941255@nixpkgs.nixlore.dev>
In-Reply-To: <86048@nixpkgs.nixlore.dev>
References: <86048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86048#issuecomment-622941255
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I encountered that in the past.... These tools need to be wrapped in order to work with `wrapQtAppsHook` and/or `wrapGAppsHook`. But, wrapping them would increase their closure size while not everyone need or use these command line versions of them. Perhaps the best solution would be to add a `withGui` build flag that will add these wrappers.
