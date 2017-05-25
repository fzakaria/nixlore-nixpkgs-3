From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: use graphical systemd user target
Date: Thu, 25 May 2017 20:11:11 +0000
Message-ID: <26094.c304111069@nixpkgs.nixlore.dev>
In-Reply-To: <26094@nixpkgs.nixlore.dev>
References: <26094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26094#issuecomment-304111069
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed the gnupg agent module to find the correct terminal every time for gpg invocations, even if logged in in different terminals. Unfortunately, this doesn't always work for SSH but we can't fix that because it's a missing feature in the SSH agent protocol. Only use one tty or `gpg-connect-agent updatestartuptty /bye`. :)
