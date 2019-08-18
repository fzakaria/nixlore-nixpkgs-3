From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sun, 18 Aug 2019 21:33:01 +0000
Message-ID: <57429.c522357527@nixpkgs.nixlore.dev>
In-Reply-To: <57429@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#issuecomment-522357527
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig 
> All the ETag test does is doing a switch-to-configuration to another config

yes, but previously this led to nginx restart, and with this PR it leads to `SIGHUP`, and nginx only reloads it's config. I've tried to debug issue but with no luck.
