From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: define firefox settings from about:config declaratively
Date: Wed, 28 Dec 2022 10:28:23 +0000
Message-ID: <21244.c1366546004@nixpkgs.nixlore.dev>
In-Reply-To: <21244@nixpkgs.nixlore.dev>
References: <21244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21244#issuecomment-1366546004
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like [programs.firefox.preferences](https://search.nixos.org/options?channel=22.11&show=programs.firefox.preferences&from=0&size=50&sort=relevance&type=packages&query=firefox) and [programs.firefox.policies](https://search.nixos.org/options?channel=22.11&show=programs.firefox.policies&from=0&size=50&sort=relevance&type=packages&query=firefox) are in nixpkgs. Home-manager has more options starting at [programs.firefox.enable](https://rycee.gitlab.io/home-manager/options.html#opt-programs.firefox.enable)

```nix
  programs.firefox = {
    enable = true;
    preferences = {
      # force hardware decoding
      "media.ffmpeg.vaapi.enabled" = true;
      "gfx.webrender.all" = true;
    };
  };
```

https://github.com/nix-community/home-manager/issues/606 has more discussion on the topic. 

I believe this issue can be closed.
