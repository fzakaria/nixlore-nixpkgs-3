From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup configuration creates borg-repo before filesystems are mounted
Date: Mon, 28 Jan 2019 16:01:03 +0000
Message-ID: <54747.c458189638@nixpkgs.nixlore.dev>
In-Reply-To: <54747@nixpkgs.nixlore.dev>
References: <54747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54747#issuecomment-458189638
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we can't put directory creation in ExecStartPre because RequiresMountsFor is checked before any of the precommands run, right?

If I remember correctly, `ReadWritePaths` must exist in `ExecStartPre` too so this is probably also the case.
Hence, you're right, the one-shot unit is the way to go. We can add the `RequiresMountsFor` option to it. However, I'm not sure if we should run `borg init` in that unit since that would make borg have access to the whole system after all.
