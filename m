From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Sat, 08 Sep 2018 09:54:11 +0000
Message-ID: <45728.c419628280@nixpkgs.nixlore.dev>
In-Reply-To: <45728@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#issuecomment-419628280
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18-09-07 19:47, Samuel Dionne-Riel wrote:
> Oof, the backport policies are really about updating software, and updating software revisions for non-major updates. I don't know if a new module should be backported. it's kind of a lot of things, and the package has deviated considerably compared to how it worked prior to this PR.

Yes but the most "risky" changes are all additions, so no regressions. And since weechat is an end-user application and not a library, potential for breakage is limited and can be tested pretty quickly.

> SInce nix, nixos and modules can be composed pretty easily, I'm not sure this should be backported.

Can they? I haven't found a good way to compose modules from different NixOS versions yet. For me the most important part of this is the scripts support, which can be used by simply fetching the weechat package from unstable. So I don't care very strongly about backporting it, but I still think it would be better. I understand the arguments against it however -- feature freeze is feature freeze.

> -- 
> You are receiving this because you modified the open/close state.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/45728#issuecomment-419607203
