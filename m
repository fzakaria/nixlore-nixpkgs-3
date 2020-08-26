From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add pipewire patch for wayland users
Date: Wed, 26 Aug 2020 17:45:15 +0000
Message-ID: <84233.c681027379@nixpkgs.nixlore.dev>
In-Reply-To: <84233@nixpkgs.nixlore.dev>
References: <84233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84233#issuecomment-681027379
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using this overlay:
```
firefox-wayland = self: super: {
  firefox = let
    src = self.fetchFromGitHub {
      owner = "colemickens";
      repo = "nixpkgs";
      rev = "nixpkgs-firefox-pipewire";
      sha256 = "1yswyxy24wjxqmjld56853vq4jq98c6wmqkybnpbg537d79xplbq";
    };
    in (import src { }).firefox;
};
```
