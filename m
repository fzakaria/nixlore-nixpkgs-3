From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enables /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 19:08:38 +0000
Message-ID: <5825.c70420841@nixpkgs.nixlore.dev>
In-Reply-To: <5825@nixpkgs.nixlore.dev>
References: <5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5825#issuecomment-70420841
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, personally, I wouldn't know anything I'd want to run in this hook. I'm not sure what to think of the batching: I'd prefer separate commands to run separately so that each of them has its own status. Also, there seems to be no way to specify the dependencies for the commands in this unit, which is a requirement for executing them safely within systemd.
