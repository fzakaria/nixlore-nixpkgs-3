From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stunnel: add module
Date: Thu, 28 Dec 2017 22:49:01 +0000
Message-ID: <33151.c354370000@nixpkgs.nixlore.dev>
In-Reply-To: <33151@nixpkgs.nixlore.dev>
References: <33151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33151#issuecomment-354370000
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least one server- or client-config needs to be present, otherwise stunnel won't start. Can this be checked?

Find inspiration via ```git grep assertions nixos``` (in the nixpkgs repo).

> In the client-mode configuration I need to supply a path to a file containing root certificates. (ca-certificates package on most other systems) Where can I find this file on NixOS to make it the default value?

I don't know if there is a canonical setting for this path, but at least until something better comes along you can use "/etc/ssl/certs/ca-bundle.crt". This is where NixOS places all configured certificates.

> Currently, stunnel runs in foreground which works pretty well. There is an option to fork into background and create a PID file, but I couldn't get that to work. Is it bad to run the process in the foreground inside the systemd service?

It matters if other services depend on this service, and you want to have correct dependency ordering. Some services fork after they are properly configured and ready to serve clients (at least that's the systemd model). systemd itself doesn't care. Look for "Type=" in "man systemd.service" to read more about the various service start-up types.
