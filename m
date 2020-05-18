From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Mon, 18 May 2020 11:33:32 +0000
Message-ID: <85542.c630122198@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-630122198
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 13:14 17.05.20, John Ericson wrote:
> I don't really care what the default is, as long as there is some
> effort to support this for at least some platforms, and it is merged
> in Nixpkgs.

In the short term I do agree. In the long term we should favor source
bootstrapped builds.

We can still have a different default by platform. We do this elsewhere
as well. Also providing an easy opt-out would probably not be entirely
unthinkable for the scenarios described above (no hydra build, no mrustc
support, …).

As a first step we might want to get this into nixpkgs with the full
bootstrap chain but not default to it yet.

The important thing here is probably to get the integration right and
not to stall that by debating what and when will be the default. I feel
like this has very high potential to burn out the contributors that are
willing to put the time in.
