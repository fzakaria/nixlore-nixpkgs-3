From: "r0chd" <r0chd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: derive active users from utmp
Date: Fri, 01 Jan 2027 16:35:03 +0000
Message-ID: <569623.c8285697378@nixpkgs.nixlore.dev>
In-Reply-To: <569623@nixpkgs.nixlore.dev>
References: <569623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569623#issuecomment-8285697378
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be way simpler to just test for logind using the `LoadState` dbus method and skip user unit handling entirely if the service is either not found or masked.
> 
> Without logind you probably don't have user sessions anyway, and it avoids any unsafe code or raw libc calls.
> 
> I also think we should definitely use logind when it's enabled, otherwise we lose for instance support for lingering users, and maybe other things that I haven't thought of yet.

while I do have a user session, I am willing to sacrifice reloading of user units for a much cleaner implementation
