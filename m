From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for the desktop protocol is missing in KIO after upgrading to plasma desktop 5.17.5
Date: Sun, 16 Feb 2020 11:37:57 +0000
Message-ID: <79707.c586696145@nixpkgs.nixlore.dev>
In-Reply-To: <79707@nixpkgs.nixlore.dev>
References: <79707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79707#issuecomment-586696145
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using socket-activated D-Bus fixes this issue:

```.nix
{
  services.xserver.startDbusSession = false;
  services.dbus.socketActivated = true;
}
```

I suspect that if the D-Bus session is started too early, the environment is not set up correctly.
