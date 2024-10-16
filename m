From: "shwewo" <shwewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Apache Guacamole
Date: Wed, 16 Oct 2024 15:51:39 +0000
Message-ID: <17879.c2417239862@nixpkgs.nixlore.dev>
In-Reply-To: <17879@nixpkgs.nixlore.dev>
References: <17879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17879#issuecomment-2417239862
X-GitHub-Login: shwewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a problem with sound/file sharing
tried version 1.5.3, 1.5.5. does someone knows what's going on?

```
Cannot create static channel "rdpdr": failed to load "guac-common-svc" plugin for FreeRDP.
WARNING:        Cannot create static channel "rdpdr": failed to load "guac-common-svc" plugin for FreeRDP.
WARNING:        Support for the RDPDR channel (device redirection) could not be loaded. Drive redirection and printing will not work. Sound MAY not work.
WARNING:        Cannot create static channel "rdpsnd": failed to load "guac-common-svc" plugin for FreeRDP.
WARNING:        Support for the RDPSND channel (audio output) could not be loaded. Sound will not work. Drive redirection and printing MAY not work.
Support for the RDPDR channel (device redirection) could not be loaded. Drive redirection and printing will not work. Sound MAY not work.
Cannot create static channel "rdpsnd": failed to load "guac-common-svc" plugin for FreeRDP.
Support for the RDPSND channel (audio output) could not be loaded. Sound will not work. Drive redirection and printing MAY not work.
```

this is what i have in journalctl --unit=guacamole-server.service
apparently there's freerdp2 shared libraries in guacd, so idk :\
