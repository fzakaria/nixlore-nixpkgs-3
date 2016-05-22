From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto service: init
Date: Sun, 22 May 2016 15:22:37 +0000
Message-ID: <15620.c220838052@nixpkgs.nixlore.dev>
In-Reply-To: <15620@nixpkgs.nixlore.dev>
References: <15620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15620#issuecomment-220838052
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather have the pid file in /run/ and use `systemd.exec.RuntimeDirectory`
Does this work without user == defaultUser when the dataDir does not exist or do we need a service.PreStart that takes care of creating and chowning?
Otherwise looks good to me.
