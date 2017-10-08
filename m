From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biboumi: init at 6.1
Date: Sun, 08 Oct 2017 14:29:18 +0000
Message-ID: <30193.c335010355@nixpkgs.nixlore.dev>
In-Reply-To: <30193@nixpkgs.nixlore.dev>
References: <30193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30193#issuecomment-335010355
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@louiz no it is not suitable, if a service stores persistent data. I had the intention that biboumi was a pure network service. `DynamicUser` has the advantage over using `nobody`, that no other service/user will have the same uid/gid. Hence you cannot expose data/resources by accident. I would not recommend `nobody` as user, if the service stores persistent data because a different service might be able to read/write to `/var/lib/biboumi`.
