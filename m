From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-graphical: Enable the 'synaptics' touchpad driver
Date: Fri, 25 Dec 2015 05:13:47 +0000
Message-ID: <11936.c167193736@nixpkgs.nixlore.dev>
In-Reply-To: <11936@nixpkgs.nixlore.dev>
References: <11936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11936#issuecomment-167193736
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: 

Since you're already touching the cd, can we set `services.openssh.permitRootLogin = "yes"`? It defaults to `without-password`, which means I can't SSH into a live system, but I need to scp a few files for a installation. The ssh server isn't running by default anyway so there's no security risk.
