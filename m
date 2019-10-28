From: "trobert" <trobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect: Add darwin support
Date: Mon, 28 Oct 2019 11:12:16 +0000
Message-ID: <71318.c546899625@nixpkgs.nixlore.dev>
In-Reply-To: <71318@nixpkgs.nixlore.dev>
References: <71318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71318#issuecomment-546899625
X-GitHub-Login: trobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully tested these changes combined with those in #68780 on linux.

However I am not sure about the `propagatedBuildInputs` change. At first I agreed but then I saw that openconnect also provides a lib. So it could make sense to propagate the dependencies for the lib users (like connman-gtk ?). 
On the other hand, I think `vpnc` should not be part of any *buildInputs.
Someone more experienced on Nix than me may be able to help more on this part.

Last, did you also test `openconnect_openssl` on darwin ? On linux it requires an addtional lib (libp11)
