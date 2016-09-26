From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: use service files from upstream when possible
Date: Mon, 26 Sep 2016 10:25:16 +0000
Message-ID: <18973.c249533974@nixpkgs.nixlore.dev>
In-Reply-To: <18973@nixpkgs.nixlore.dev>
References: <18973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18973#issuecomment-249533974
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running syncthing under a user instance, we can use the upstream files - there is no reason to maintain our own, which is what this patch does.

When run as a named system instance, there is currently an issue with nixos, correct, but as `systemctl status syncthing` shows you from where the file is being loaded, that is really no different from any other package where we create a new file that overrides whatever was shipped by upstream.
