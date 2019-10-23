From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: auto-enable preferred display managers for DE's
Date: Wed, 23 Oct 2019 02:36:42 +0000
Message-ID: <71515.c545237737@nixpkgs.nixlore.dev>
In-Reply-To: <71515@nixpkgs.nixlore.dev>
References: <71515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71515#issuecomment-545237737
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the problem is that setting the value of `services.xserver.displayManager.gdm.enable` in line 583 on the condition if `gdm.enable` in line 157. similiar problems arise for lightdm and sddm.
You can see in the diff, that the old value didn't depend on lightdm being set, because this would also lead to an infinite recursion. 

EDIT:
Maybe a solution would be an option like `...xserver.displayManager.activated = "lightdm";` because there can only be a single displayManager enabled anyway?
