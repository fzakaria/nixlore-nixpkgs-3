From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The piwik module has permission errors related to the unix socket it uses.
Date: Mon, 31 Jul 2017 07:46:12 +0000
Message-ID: <27704.c318993679@nixpkgs.nixlore.dev>
In-Reply-To: <27704@nixpkgs.nixlore.dev>
References: <27704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27704#issuecomment-318993679
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would probably be it.

I didn't set a user initially, but got an error about webServerUser being
unknown. After that I got lazy and used the piwik user rather than reading
the module.

I'll retrace my steps when I get to work tomorrow and see how things go
with the nginx user / try to figure out why the default wasn't working for
me.

On 31 Jul 2017 5:20 PM, "florianjacob" <notifications@github.com> wrote:

> Could you post your piwik / nginx nixos config, please?
>
> The socket should be owned by nginx, not by piwik. Could it be that you
> set piwik.webServerUser to piwik, instead of leaving the nginx default?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/27704#issuecomment-318988962>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABDhrCiUH_jx8AZHY-cnicK2H-luQZAyks5sTYBDgaJpZM4OmJ4F>
> .
>
