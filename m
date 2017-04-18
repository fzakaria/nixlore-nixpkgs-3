From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Thunderbird: Fix default mail client detection
Date: Tue, 18 Apr 2017 16:18:27 +0000
Message-ID: <24961.c294897457@nixpkgs.nixlore.dev>
In-Reply-To: <24961@nixpkgs.nixlore.dev>
References: <24961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24961#issuecomment-294897457
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is hacky because 
1. we do not want to use wrapProgram (which wrapGAppsHook uses), because it would wrap a symlink, leading to one extra useless resolve step.
2. it allows to factorize the code for gtk3 & wrapGAppsHook and gtk2 (without the hook) into one execution flow.
