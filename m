From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing defaultGateway does not apply on `switch`
Date: Mon, 12 Oct 2015 09:38:21 +0000
Message-ID: <10344.c147349569@nixpkgs.nixlore.dev>
In-Reply-To: <10344@nixpkgs.nixlore.dev>
References: <10344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10344#issuecomment-147349569
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT this has two parts:

a) the network-setup unit was not triggered
b) even triggering network-setup manually did not cause a change as long as the old default route was still active (the old route was a wrong IP on the same subnet as the new one). Looking at the start script - it seems overly simple and not able to handle this case.
