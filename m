From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] truvari:1.3.2->1.3.4
Date: Sun, 01 Mar 2020 17:23:28 +0000
Message-ID: <81177.c593121367@nixpkgs.nixlore.dev>
In-Reply-To: <81177@nixpkgs.nixlore.dev>
References: <81177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81177#issuecomment-593121367
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some other potential changes in
https://github.com/KoviRobi/nixpkgs/tree/zhf-20.03-fix-truvari

Which is tied to ZHF #80379

One change is that it might be better to ask the application developer if it's better to have exact versions, or not -- which is what I have done and it lead to an upstream patch so we won't have to have ad-hoc patches on it in the future (currently I pull in just the patch, but this won't be necessary for later versions) :)

The other is (and I am not sure on the official stance on this), it might be better to use `python3.pkgs.callPackage` (which I believe is the same as `python3Packages.callPackage`)
