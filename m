From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.enable: udhcpc does only three retries, logic finicky
Date: Wed, 05 Dec 2018 23:39:24 +0000
Message-ID: <41012.c444693403@nixpkgs.nixlore.dev>
In-Reply-To: <41012@nixpkgs.nixlore.dev>
References: <41012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41012#issuecomment-444693403
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in the absence of comments to the contrary, infinite retries make a lot of sense as a default.

The main reason I can imagine to actively not want them is if there's some security reason to not have the device remain on the network if it doesn't receive manual attention right away. I'd suggest that there are much better ways to implement any security property along those lines.

With regard to debugging a failing boot, other than the security concern, I don't see how infinite retries make it harder. They seem to make it easier.
