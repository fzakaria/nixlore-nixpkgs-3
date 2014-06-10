From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use pam_env to properly setup system-wide env
Date: Tue, 10 Jun 2014 10:16:52 +0000
Message-ID: <2692.c45596432@nixpkgs.nixlore.dev>
In-Reply-To: <2692@nixpkgs.nixlore.dev>
References: <2692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2692#issuecomment-45596432
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, that's not a critical issue, but still there is a difference.
After you upgrade the kernel your system keeps working as it was until you restart.
In this case your system kinda _breaks_ until you relogin. Well, not really breaks, but strange things might start happening when you run `sudo` until you relogin because of those three variables that I removed from `sudoers`.
