From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Azure version of NixOS blob
Date: Sun, 26 Apr 2020 00:15:05 +0000
Message-ID: <36262.c619458428@nixpkgs.nixlore.dev>
In-Reply-To: <36262@nixpkgs.nixlore.dev>
References: <36262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36262#issuecomment-619458428
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks. I understand official images that can be easily booted are desirable. It's what I'm working towards.

Until we get official platform images, we had/have a few options:

0. Bare minimum: Make it easy to self-build/upload/boot (prerequisite for moving forward; done).

1. Use Shared Image Galleries, make a little service so that people can grant permission to a NixOS Gallery to their subscription, since I don't think we can make a Gallery image public. This greatly reduces friction, but it's not quite the same as being a platform image and might have implications on image availability and storage costs.

2. Someone can write the publisher script to push the managed disk blob to storage and make it public; and the consumer script to copy the VHD blob and then make a managed disk from it. I will **not** be doing this as I think Azure needs to finally finish making disk scenarios work without requiring storage accounts, and I've already written enough bash here to accommodate Azure.

QUESTION: I will probably work on the Shared Image Gallery approach unless people think that's a waste of time. How important is it to you that images are available everywhere, versus maybe having to make a single HTTP request to make them show available to your tenant/subscription?
