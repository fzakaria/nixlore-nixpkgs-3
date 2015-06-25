From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make mariadb conform to multiple-outputs
Date: Thu, 25 Jun 2015 15:44:29 +0000
Message-ID: <8494.c115299252@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-115299252
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the reason I did this in the first place is that it's the only way to
fix the mariadb situation for packages like amarok which embed the server
and break at application startup when they can't find the character sets
which are provided in the new $data directory.

On Thu, Jun 25, 2015, 07:06 Vladimír Čunát notifications@github.com wrote:

> Much of this discussion seems general to multiple-output handling, it
> seems. The whole situation in there's rather complicated, I found when
> digging into it, and proper resolution is probably better not hurried
> before this release. Maybe pick the update at least to staging, if it's
> tested, and leave more complex changes after branching it off?
> 
> The release... is already unlikely to happen this month, but that belongs
> into another thread, I guess.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8494#issuecomment-115269406.
