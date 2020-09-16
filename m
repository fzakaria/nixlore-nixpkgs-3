From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add pipewire patch for wayland users
Date: Wed, 16 Sep 2020 13:35:38 +0000
Message-ID: <84233.c693409567@nixpkgs.nixlore.dev>
In-Reply-To: <84233@nixpkgs.nixlore.dev>
References: <84233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84233#issuecomment-693409567
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am using this overlay:
> 
> ```
> firefox-wayland = self: super: {
>   firefox = let
>     src = self.fetchFromGitHub {
>       owner = "colemickens";
>       repo = "nixpkgs";
>       rev = "nixpkgs-firefox-pipewire";
>       sha256 = "1yswyxy24wjxqmjld56853vq4jq98c6wmqkybnpbg537d79xplbq";
>     };
>     in (import src { }).firefox;
> };
> ```

I tried this firefox overlay on sway, probably unrelated, but I just get a black screen and a cursor when sharing my screen. Probably configuration right? At least, there's a moving cursor, which is an improvement from the total black screen from before.
