From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Enable configuring permissions of home dir
Date: Fri, 27 Dec 2019 11:40:55 +0000
Message-ID: <76552.c569252735@nixpkgs.nixlore.dev>
In-Reply-To: <76552@nixpkgs.nixlore.dev>
References: <76552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76552#issuecomment-569252735
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I figured out what you mean. Are you saying that the preStart script creating the necessary directories is being run by `transmission` as this is the user of the systemd service? Meaning that if the user `transmission` can't create these directories then the service will fail?

I'm not sure how exactly your changes improve that, nothing there elevates the permissions of the preStart script so that the `mkdir` command is being run `root`. Besides, I think if someone chooses such a non standard directory as a download-dir, it's rather reasonable that he will manually create it and then the preStart script will only set the permissions.
