From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Thu, 12 Dec 2019 12:56:01 +0000
Message-ID: <53843.c564995600@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-564995600
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is most likely because LightDM falls back to user-session=default and the elementary greeter cannot handle unknown sessions: elementary/greeter#368
> 
> This is not an issue with default gtk greeter, which will choose first session in the list when default/last session does not exist.

The second screenshot is weird, I think it should make some sort of selection https://github.com/elementary/greeter/pull/290.

 I may need to find this code in lightdm-gtk-greeter (or comparable in gdm) to cargo cult for elementary/greeter#368 :smile:.
