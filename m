From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM doesn't get global NixOS environment
Date: Mon, 09 Sep 2019 21:42:49 +0000
Message-ID: <68383.c529678917@nixpkgs.nixlore.dev>
In-Reply-To: <68383@nixpkgs.nixlore.dev>
References: <68383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68383#issuecomment-529678917
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also wondering why lightdm could never successfully run `plymouth --ping` even when I had it enabled 
* https://github.com/canonical/lightdm/blob/ff1c38c0616b3df66a5002ed7f531d53f218dfab/src/plymouth.c#L52

That's also because of this. PATH wasn't set at all for plymouth to be available.
