From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 17.03: infinite recursion with dynamic mount points.
Date: Thu, 06 Apr 2017 12:25:13 +0000
Message-ID: <24570.c292157739@nixpkgs.nixlore.dev>
In-Reply-To: <24570@nixpkgs.nixlore.dev>
References: <24570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24570#issuecomment-292157739
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance I don't see anything which might produce this loop. The loop should be something between `fileSystems` and `users.users.*.home` and `rpcbind` doesn't touch file systems.

Do I understand correctly that reverting this commit makes the issue go away?
