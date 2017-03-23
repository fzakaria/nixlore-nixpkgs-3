From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion when using allowUnfree
Date: Thu, 23 Mar 2017 21:39:05 +0000
Message-ID: <24251.c288868497@nixpkgs.nixlore.dev>
In-Reply-To: <24251@nixpkgs.nixlore.dev>
References: <24251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24251#issuecomment-288868497
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would I go about using that in this context?
```nix
services.xserver = {
  enable = true;
  videoDrivers = lib.mkMerge [
    (lib.mkIf config.nixpkgs.config.allowUnfree [ "nvidia" ])
    [ "nouveau" ]
  ];
};
```
and

```nix
services.xserver = lib.mkMerge [
  {
    enable = true;
    videoDrivers = [ "nouveau" ];
  }
  (lib.mkIf config.nixpkgs.config.allowUnfree {
    enable = true;
    videoDrivers = [ "nvidia" ];
  })
];
```

produce exactly the same error.
