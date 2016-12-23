From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv doesn't work for non-root users in grsecurity
Date: Fri, 23 Dec 2016 09:59:12 +0000
Message-ID: <21327.c268966188@nixpkgs.nixlore.dev>
In-Reply-To: <21327@nixpkgs.nixlore.dev>
References: <21327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21327#issuecomment-268966188
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general idea is to have an initially privileged stub that sets up the sandbox, marked suid (called via wrapper most likely, in our case) to allow ordinary logins to use it. You'd need to read the `buildFHSUserEnv` sandbox code to see exactly what its sandbox init involves. The privileged stub would do pretty much the same thing (possibly sans user namespace, depending on whether it's just used to allow non-privileged users to perform the sandbox init).
