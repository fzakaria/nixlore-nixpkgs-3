From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: compile against qt 5.6
Date: Fri, 10 Mar 2017 13:53:22 +0000
Message-ID: <23688.c285673991@nixpkgs.nixlore.dev>
In-Reply-To: <23688@nixpkgs.nixlore.dev>
References: <23688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23688#issuecomment-285673991
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to mark packages broken when they don't compile with a particular version. Although this fixes the top-level `vlc` attribute, Hydra will hopelessly churn trying to build `libsForQt57.vlc`. The trick is to set `meta.broken = builtins.compareVersion qtbase.version "5.7.0" >= 0`.
