From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Fri, 23 Jan 2015 11:03:15 +0000
Message-ID: <2281.c71178372@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-71178372
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`uname` should be mostly deterministic since the kernel timestamp is deterministic.  The hostname might not be deterministic though.  I think PID could be made deterministic if the build system moves towards using one container per build.  This also makes it possible to make the hostname deterministic by using the UTS namespace.

`proot` sounds like a good idea, but I haven't seen too many path problems in these patches. I don't see any documentation for proot indicating that it provides hostname, system-time and more. We have the libfaketime which is supposed to set the time to a fixed value, which is a similar low-level approach.
