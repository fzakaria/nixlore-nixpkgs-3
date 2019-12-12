From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Thu, 12 Dec 2019 09:40:38 +0000
Message-ID: <75103.c564928228@nixpkgs.nixlore.dev>
In-Reply-To: <75103@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#issuecomment-564928228
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Oh yeah, completely missed that. I guess systemd then ensures, the socket can only be accessed by the corresponding service?

Binding is no problem though, since this is done by systemd, not spacecookie.

I have updated the service to work with the [new spacecookie release](https://github.com/sternenseemann/spacecookie/releases/tag/0.2.1.1) and `DynamicUser`.

Still looking into a test, but we'll have to wait for the hackage-package-update anyways.

@dasJ can you have another look at the changed service/socket config?
