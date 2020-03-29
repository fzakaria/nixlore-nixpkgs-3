From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Sun, 29 Mar 2020 22:53:33 +0000
Message-ID: <83630.c605714743@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-605714743
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this PR to remove the `--exec` flag in favor of `<(cmd)`. It now detects named pipes and used `cat` to read them, still using `install` for regular paths. I didn't bother adding the `chmod 644` since `-rw-r--r--` seems to be the default permissions anyway, it's just there on the `install` because it's easy to be specific there.
