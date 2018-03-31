From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add channel-critical tests for all display managers
Date: Sat, 31 Mar 2018 16:51:07 +0000
Message-ID: <25131.c377706792@nixpkgs.nixlore.dev>
In-Reply-To: <25131@nixpkgs.nixlore.dev>
References: <25131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25131#issuecomment-377706792
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the test for sddm is already operational it should also be testing in cases where people have mixed up Qt versions. Mixed up Qt versions shouldn't lead to sddm failing, because that is a complete system failure. The impact any one user should have should be limited to their own user accounts, because otherwise it becomes a DoS attack vector. 

Imagine working at a large company with a shared NFS Nix store and then doing something that causes this message. It would result in all users not being able to login anymore, until a system administrator would learn about this particular problem. It seems unworkable.

It might be that I misunderstood the situation, but not being able to login in any desktop environment, because of something a user has done (even if it is the administrator in systemPackages) seems to be something that should be avoided at all cost. 

NixOS configuration in shipped and enabled modules should always go first (unless one starts doing `mkForce`, etc.). This is how I imagine most users would expect the system to work. Details such as mixed Qt versions are the problem of the NixOS system designers and a user (this includes system administrators) should never see this.
