From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Sun, 27 Dec 2015 23:00:30 +0000
Message-ID: <10492.c167446624@nixpkgs.nixlore.dev>
In-Reply-To: <10492@nixpkgs.nixlore.dev>
References: <10492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10492#issuecomment-167446624
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird - I can reproduce and confirm this as well.  When socketActivation is enabled, the systemd docker.service unit being generated does not contain zfs-user in the Environment="PATH=..." line.  I don't know why that's happening.
