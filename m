From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't set shells as default whenever enabled
Date: Sat, 25 Jan 2014 18:14:19 +0000
Message-ID: <1576.c33295580@nixpkgs.nixlore.dev>
In-Reply-To: <1576@nixpkgs.nixlore.dev>
References: <1576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1576#issuecomment-33295580
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not sufficient because `/etc/profile` (for Bash) or `/etc/zprofile` (for Zsh) won't be generated. Without the specific settings in those files, the shells don't work properly. The worst symptom is that remote non-interactive sessions don't have their PATH set properly.
