From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Fri, 11 Jan 2019 10:23:09 +0000
Message-ID: <39871.c453469020@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-453469020
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we still want to declare the sessions in passthru?

Right, there's that too. Yes, I'm not happy about seeing the trace all time.

I'd say either in passthru or something like this:
```
extraSessionsFilePackages = [ 
  {
    package: pkgs.gnome3.gnome-session;
    sessions = [ "gnome" "gnome-xorg" ];
  }
];
```
This might be cleaner, as the it's a bit closer to where it's being used?

Though it should be possible to do some sanity checking in `mkDesktops` too I think (as that's done at build time).
