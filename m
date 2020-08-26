From: "efouladi" <efouladi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add pipewire patch for wayland users
Date: Wed, 26 Aug 2020 17:54:40 +0000
Message-ID: <84233.c681031950@nixpkgs.nixlore.dev>
In-Reply-To: <84233@nixpkgs.nixlore.dev>
References: <84233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84233#issuecomment-681031950
X-GitHub-Login: efouladi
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

Thanks. this works. The sha is wrong though. On a different note, the whole reason I wanted to use this is to utilize the cache but it doesn't seem to be working. NixOS still tries to compile it from the source
