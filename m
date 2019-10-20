From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Sun, 20 Oct 2019 01:36:33 +0000
Message-ID: <65399.c544211812@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-544211812
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do 
```
dontWrapQtApps = true;
makeWrapperArgs = [
  "\${qtWrapperArgs[@]}"
];
```

I've documented to do the something like this for gtk applications recently
> https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues
