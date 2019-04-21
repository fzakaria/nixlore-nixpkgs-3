From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nzbget: Fix script for copying default config file template
Date: Sun, 21 Apr 2019 21:55:30 +0000
Message-ID: <51235.c485285132@nixpkgs.nixlore.dev>
In-Reply-To: <51235@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235#issuecomment-485285132
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli nzbget I would probably suggest keeping the separate nzbget user, adding something like `serviceConfig.UMask = "0002";` to the systemd service, and then for each user who needs access you can add `extraGroups = [ "nzbget" ];` so users can access the files. The problem with `DynamicUser` is that files become inaccessible to the user.
