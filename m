From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx serving nix store paths sets last-modified header to unix+1 timestamp
Date: Sun, 29 Jul 2018 13:04:14 +0000
Message-ID: <25485.c408676542@nixpkgs.nixlore.dev>
In-Reply-To: <25485@nixpkgs.nixlore.dev>
References: <25485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25485#issuecomment-408676542
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my testing, this sends the correct etag, but does not send the 304 not
modified, when the etag matches.
Also, the header gets stripped out when compression is enabled.

On Sun, Jul 29, 2018, 14:54 Akii <notifications@github.com> wrote:

> Explanation how to configure nginx to use the hash from the nix path:
> https://nixos.wiki/wiki/Nginx#Correct_Caching_when_Serving_Static_Files_from_.2Fnix.2Fstore
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/25485#issuecomment-408675984>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAnfpEGW6x31I2WS02ZPG4LRosPQHu_1ks5uLbCJgaJpZM4NPcks>
> .
>
