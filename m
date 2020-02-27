From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox "Kernel driver not accessible"
Date: Thu, 27 Feb 2020 21:54:02 +0000
Message-ID: <76108.c592195955@nixpkgs.nixlore.dev>
In-Reply-To: <76108@nixpkgs.nixlore.dev>
References: <76108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76108#issuecomment-592195955
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue as well and was able to solve it. It seems that it was caused by having `virtualbox` under `environment.systemPackages` as well as `virtualisation.virtualbox.host.enable = true`. I removed it from `systemPackages` and it now it works.
