From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] displaylink: changed systemd start to not block
Date: Sun, 09 Dec 2018 09:44:17 +0000
Message-ID: <51760.c445523579@nixpkgs.nixlore.dev>
In-Reply-To: <51760@nixpkgs.nixlore.dev>
References: <51760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51760#issuecomment-445523579
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean one could build a patch that places `PATH=@systemd@/bin:$PATH` on the second line and the replaces the systemctl command that is also in the same file.
The patch itself would be then substituted with `substituteAll` to replace `@systemd@` with the actual systemd reference.
