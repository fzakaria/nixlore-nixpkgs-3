From: "UnderTheCarpet" <UnderTheCarpet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protect users when disabling users.mutableUsers
Date: Mon, 15 Oct 2018 06:35:49 +0000
Message-ID: <22082.c429724883@nixpkgs.nixlore.dev>
In-Reply-To: <22082@nixpkgs.nixlore.dev>
References: <22082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22082#issuecomment-429724883
X-GitHub-Login: UnderTheCarpet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran in exactly this issue. I have only defined an SSH key for an unprivileged user, nothing else. Now I'm locked out of the system.

Could this be solved, by removing
```
             || cfg.openssh.authorizedKeys.keys != []
             || cfg.openssh.authorizedKeys.keyFiles != [])
```
for users in `wheel` in the assertion above? Forcing that at least one `wheel` user (or root) has set a password. Having a SSH-key for a wheel user is just not relevant in the context here, is it?
