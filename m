From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme timeout because services.nginx takes time to start
Date: Sun, 08 Mar 2020 13:18:04 +0000
Message-ID: <81842.c596204919@nixpkgs.nixlore.dev>
In-Reply-To: <81842@nixpkgs.nixlore.dev>
References: <81842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81842#issuecomment-596204919
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @arianvp Should adding to after what is already added to wants fix the issue?

I'm scared that won't work. The lack of `after` here is very deliberate

`nginx` pulls in `acme-selfsigned-${cert}.service` (Through `after=` and `wants=`) to create fake certs, as nginx crashes hard when certificate paths aren't present.  
We want `nginx` to start up _before_ the acme challenge is initiated, as nginx is responsible for serving the `acme-challenge` director to complete it. If `acme-${cert}` starts before nginx, it will always fail.


It's all a bit mind-boggling and the dependencies are a bit complicated. I wish it was a bit more simpler too.


However; isn't what we want here `Before=` instead?  We want to guarentee that `nginx` is running _before_ the certificate request is fired off.  So adding a   `Before=acme-${cert}.service` to `nginx.service` might work? I'll see if that fixes it..
