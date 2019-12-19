From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/3proxy: manual validation fix
Date: Thu, 19 Dec 2019 22:43:38 +0000
Message-ID: <76069.c567710493@nixpkgs.nixlore.dev>
In-Reply-To: <76069@nixpkgs.nixlore.dev>
References: <76069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76069#issuecomment-567710493
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, this fixes the issue.
> 
> Is it intentional the module is using `services._3proxy` for config (with the underscore)?

Yes. Just `services.3proxy` is invalid and `services."3proxy"` might not be obvious to use. No one had any concerns with `services._3proxy` so...
