From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Thu, 16 Jan 2020 16:18:25 +0000
Message-ID: <77734.c575227829@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#issuecomment-575227829
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I just re-read both your comments and yeah, I happen to (fortunately) understand nix packaging. I understand (now)  how services in Nix are handled, just like bins are moved to $out/bin, services are moved to $out/....servies path.... Fine. 

With that understanding I want to say that the module I am submitting is very different and cannot make use of anything but adapted code from upstream. 

In my code- I have two things- one is an instantiable "onedrive@" service, which instantiates on config directories. The other is a launcher service which launches each of these instantiated services.

The upstream code cannot be reused for that purpose without adapting.

@aanderse I will fix spacing.
