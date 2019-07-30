From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 30 Jul 2019 18:06:12 +0000
Message-ID: <65397.c516529709@nixpkgs.nixlore.dev>
In-Reply-To: <65397@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#issuecomment-516529709
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the rest of the configuration, it doesn't seem feasible to model the structure of all the config files, so we'd have to have something like `environment.etc` but for `/var/lib/sympa`. The other problem is that some (most?) of these files are editable from the Sympa web UI.

I'd propose to leave the rest of the configuration (i.e. other than `sympa.conf` and `robot.conf`) unmanaged by NixOS as it still allows you to:
* install an empty configuration and edit it through the web UI
* manually import the configuration (and archives) from a backup
