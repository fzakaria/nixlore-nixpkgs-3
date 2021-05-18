From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Tue, 18 May 2021 13:36:20 +0000
Message-ID: <85073.c843177930@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-843177930
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only other thing that could be going wrong is that the `ExecStartPost` stanza is failing (it really shouldn't be able to!) and what you're seeing is the effect of systemd trying to restart the service. Can you make sure you get us logs from *all* attempts to start the service?
