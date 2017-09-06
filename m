From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Wed, 06 Sep 2017 21:09:52 +0000
Message-ID: <24711.c327613595@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-327613595
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann With @tilpner's workaround I can start X but the GPU stays turned on. My guess is that the systemd service starts and turns off the GPU. Then we turn it back on to start X but without stopping the service so its state doesn't match the card's state anymore (should be service on = card off). To turn the dedicated card back off you need to stop and restart the service (`systemctl start bumblebeed` won't do because it's already started).

To circumvent this I used:

```
systemd.services.bumblebeed.after = [ "display-manager.service" ];
```

but the problem persists, so I'm pretty much stumped. My only idea is that the service somehow starts too soon after X. My solution starts it much later, maybe that's why it works, but that is a wild guess. I'm ok with this since I've been constantly powering the dedicated card on this laptop for two years, while rendering on the onboard chip...
