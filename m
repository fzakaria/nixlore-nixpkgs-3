From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: adjust renewal timer options
Date: Sun, 23 Feb 2020 13:09:43 +0000
Message-ID: <80856.c590067184@nixpkgs.nixlore.dev>
In-Reply-To: <80856@nixpkgs.nixlore.dev>
References: <80856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80856#issuecomment-590067184
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first two look good to me! I probably need this on my own setup with the 28 certs I'm trying to validate there, to avoid rate limits :stuck_out_tongue: 

As for the additionalLegoRenewFlags, I actually had something similar (`extraFlags`) before I made the PR for lego (#77578, actually it was [here](https://github.com/redbrick/nix-configs/blob/67a927d9bc3cf0507e8c06f637dbbb0b4a6d676f/services/certs/rbacme.nix#L120)) . I removed it because I felt it was too solution specific, and if we were to change acme clients again, this flag would have to be deprecated. With the other options like mustStaple and dnsPropagationCheck, at least if the next client has those features we can rewrite the arguments, but if people have random extra arguments then we can only break their configuration.

I am not against the idea either, for power users there is certainly desire to allow for custom flags to the service, but they run the above risk of it breaking some day. Would love to hear some other opinions on the matter. :slightly_smiling_face:
