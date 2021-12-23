From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox "Kernel driver not accessible"
Date: Thu, 23 Dec 2021 21:41:04 +0000
Message-ID: <76108.c1000534877@nixpkgs.nixlore.dev>
In-Reply-To: <76108@nixpkgs.nixlore.dev>
References: <76108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76108#issuecomment-1000534877
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OP posted that he had already taken this measure.

The OP wrote:

>  But I don't have virtualbox in my user environment

I wonder if they really meant they don't have it in `users.users.<name>.packages`.  This seems like a more reasonable interpretation of "user environment" than `environment.systemPackages`.

If they meant the former and they have the package in the latter then the fix described by others, removing it from `environment.systemPackages`, might help.

Independent of that, maybe `virtualisation.virtualbox.host.enable` should come along with an assertion that `virtualbox` isn't in `environment.systemPackages`?  Maybe only when hardening is enabled.
