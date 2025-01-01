From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container network interfaces dependency loop
Date: Wed, 01 Jan 2025 18:46:20 +0000
Message-ID: <75951.c2567109248@nixpkgs.nixlore.dev>
In-Reply-To: <75951@nixpkgs.nixlore.dev>
References: <75951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75951#issuecomment-2567109248
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m seeing this issue as well for GitLab for quite some time, and I need to run a `systemctl start gitlab.target` in the container after it has finished to start to fully start GitLab.

I’ve read that some people use a timer to work around the issue, and let the container start before actually starting the services that need networking.
