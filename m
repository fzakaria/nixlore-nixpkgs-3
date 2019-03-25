From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Prometheus 2 service in parallel with 1.x version
Date: Mon, 25 Mar 2019 11:45:27 +0000
Message-ID: <49802.c476161831@nixpkgs.nixlore.dev>
In-Reply-To: <49802@nixpkgs.nixlore.dev>
References: <49802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49802#issuecomment-476161831
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would in both cases use `StateDirectory` instead of relying on `home`. System users in general shouldn't have a home directory unless for compatibility reasons (the service is hard coded to look stuff up in $HOME).  I'm pretty sure prometheus doesn't do this so not allocating a home directory should be safe.

This also makes it possible to later switch to `DynamicUser` instead.
