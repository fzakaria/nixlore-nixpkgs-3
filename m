From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/atd : remove non-deterministic test of batch command
Date: Thu, 22 Mar 2018 08:04:29 +0000
Message-ID: <37507.c375210906@nixpkgs.nixlore.dev>
In-Reply-To: <37507@nixpkgs.nixlore.dev>
References: <37507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37507#issuecomment-375210906
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that time to complete on the guest depends a lot on host load. So having the guest  wait a minute or so for batch to run may or may not work. Of course we could increase wait time but that doesn't fix the underlying non-determinism.

On March 22, 2018 8:58:39 AM GMT+01:00, "Bjørn Forsman" <notifications@github.com> wrote:
>Thanks! I noticed there was some Hydra failure but didn't understand
>why. Actually, I still don't understand why. The batch command is run
>in the VM / guest, which has a separate "load" metric from the host.
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/37507#issuecomment-375209686
