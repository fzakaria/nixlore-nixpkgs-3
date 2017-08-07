From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-common-config: Refactor, clean up
Date: Mon, 07 Aug 2017 21:09:55 +0000
Message-ID: <27949.c320781439@nixpkgs.nixlore.dev>
In-Reply-To: <27949@nixpkgs.nixlore.dev>
References: <27949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27949#issuecomment-320781439
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we revisit this? I agree organizing *entirely* around feature flags/versions is harder to follow than organizing by purpose/topic (fuzzy as that can be).  Is it possible to improve things along the lines in this proposal without completely changing the primary organizing principle?

Of more immediate concern is that the config no longer builds on i686, some previously optional but now required configs are evidently platform dependent (e.g., `NUMA` and `KEXEC_FILE`).
