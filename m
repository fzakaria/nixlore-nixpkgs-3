From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Sun, 22 May 2016 13:07:27 +0000
Message-ID: <15562.c220831482@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-220831482
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making it independent so quickly :+1: 
I added a few more comments. Maybe it's also a good idea to create the output directory in preStart and then set `systemd.service.PermissionsStartOnly` and `systemd.exec.{User,Group}` just like the acme service does. This way openssl client will not be run as root.

I'm not sure if it's worth it though.

Can you please add documentation?

cc @fpletz
