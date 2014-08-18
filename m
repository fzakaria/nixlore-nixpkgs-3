From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: don't set variables for gstreamer-0.10 (fix #3652)
Date: Mon, 18 Aug 2014 14:40:17 +0000
Message-ID: <3653.c52501458@nixpkgs.nixlore.dev>
In-Reply-To: <3653@nixpkgs.nixlore.dev>
References: <3653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3653#issuecomment-52501458
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should use a wrapper, so the mixer has a GST_PLUGIN_PATH, and a sane one (just the plugins). This way it may have some problems finding the plugins, but I didn't test. After this, I wouldn't even add the plugins into systemPackages.
