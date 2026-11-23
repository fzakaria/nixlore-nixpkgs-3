From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.3 -> 2.13.1
Date: Mon, 23 Nov 2026 19:04:24 +0000
Message-ID: <590575.c7111054604@nixpkgs.nixlore.dev>
In-Reply-To: <590575@nixpkgs.nixlore.dev>
References: <590575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590575#issuecomment-7111054604
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123190424.1rPx38EeyXJBR77S9a-Tm5dEP8Yse79tlJ_FKyQWce4@z>

> > Thanks for preparing the update. Do we really want to enable both IPMI plugins by default on Linux? I think only the new go based plugin should be shipped by default and FreeIPMI an optional fallback. I haven't checked the logs when running this config yet. Currently running a `nixpkgs-review`.
> 
> I just followed the upstream build flags, to be as little opinionated as possible. I assume upstream has a reason to build both.

All good. FreeIPMI can still be selected through config this way and the runtime takes care of not loading both. You can ignore my remarks about that.

> 
> > The aarch64 test failed on my builder in the `nixpkgs-review`. The guest ssh backdoor didn't come up. Not related to the package update.
> 
> What build flags did you use? It builds with:

It builds fine on aarch64-linux for me as well, and the NixOS VM Test failure is likely just a hiccup of my aarch64 builder and should not be related to the package update. I can try rerunning to confirm it works.

**edit**: confirmed it works on retry. Looks like my first attempt executed the test locally in TCG mode instead of the remote builder.
