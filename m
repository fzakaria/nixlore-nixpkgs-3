From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv: Create a setuid wrapper
Date: Sun, 01 Jan 2017 12:07:47 +0000
Message-ID: <21387.c269900641@nixpkgs.nixlore.dev>
In-Reply-To: <21387@nixpkgs.nixlore.dev>
References: <21387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21387#issuecomment-269900641
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacekitteh I think the idea is that, once the user namespace is in effect, you may happen upon code paths where the checking logic gets confused and lets you do things with elevated privilege that affects resources/whatever in the parent namespace. As long as you need to acquire `sys_admin` first, getting onto that path is a little harder (and you then don't even strictly need it, because `sys_admin` lets you do anything anyway).
