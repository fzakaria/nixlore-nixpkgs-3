From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 11 Dec 2019 13:17:25 +0000
Message-ID: <53843.c564534676@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-564534676
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  12:16 \<jtojnar\> I think we would be fine with just dropping defaultSession altogeher
12:16 \<jtojnar\> and implement autologin session per DM
>  12:24 \<worldofpeace\> So yeah, I think you can drop this weird global default/defaultSession and just have code paths useful for autologin.

Yeah, this makes sense to me too, the main use-case is auto-login. We're also able to support this for all display managers with a tweak to the setSessionScript which is good :+1:.

I don't think the other use-cases are that important tbh, the most important thing is getting the auto login stuff right, to eg. unblock https://github.com/NixOS/nixpkgs/pull/56988 (looks like we'll get some more bang for deprecating things :).
