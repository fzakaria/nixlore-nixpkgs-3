From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/none: remove
Date: Thu, 02 Apr 2020 15:30:18 +0000
Message-ID: <84037.c607917423@nixpkgs.nixlore.dev>
In-Reply-To: <84037@nixpkgs.nixlore.dev>
References: <84037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84037#issuecomment-607917423
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case this (bisected) caused a different error: after a successful switch to the new configuration, sddm does not list the available sessions (in the lower left corner) and does not launch any session when I login (one of my users uses stock plasma5, another custom .xsession). My configuration is:

    services.xserver.displayManager.sddm.enable = true;
    services.xserver.desktopManager.plasma5.enable = true;
