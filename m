From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add simp_le, a simple non-interactive ACME client, with a NixOS service
Date: Mon, 07 Dec 2015 17:30:46 +0000
Message-ID: <11528.c162601012@nixpkgs.nixlore.dev>
In-Reply-To: <11528@nixpkgs.nixlore.dev>
References: <11528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11528#issuecomment-162601012
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, I haven't known about your PR! Now that I look at it it looks cleaner to me in turn ~_^. I think we can take your implementation (it being the first) unless you want it otherwise.

Things to take from me, I guess:
1.  `user` and `group` options (with `sudo` implementation)
2. `escapeShellArg` for the directory.
3. `postRun`, which should be executed only if re-issuing happened (exit code == 0). I don't think we can do better than that for servers reloading -- we can't cover all cases by ourselves.
4. Why is `$WEBROOT` needed?
5. `escapeShellArg` for e-mail.
6. Update `simp_le`; new version is incompatible w.r.t. required modules (needs `user_account.json`)

Things I clearly like more:
1. More specific types.
2. `validMin`
3. Multiple domains with separate settings and state directories.
4. `SuccessExitStatus` and `timerConfig.Unit`

(Notice that while it looks like there are more things "to take from me" they are all trivial)
