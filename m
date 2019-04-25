From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoneminder auto-upgrades are not supported
Date: Thu, 25 Apr 2019 09:25:08 +0000
Message-ID: <54630.c486593037@nixpkgs.nixlore.dev>
In-Reply-To: <54630@nixpkgs.nixlore.dev>
References: <54630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54630#issuecomment-486593037
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't aware of this issue until just now, hence the rather late reply.

> #53495 added Zoneminder, but it seems there is no code that handles upgrades, while that is provided by upstream and for example the Ubuntu packaging.

That is correct - so far we have only released a single version in nixpkgs but of course it will come back and bite us.

> It seems to be more of a developer preview version on NixOS than something that could be used by end-users in a production environment. I would have added a flag like service.zoneminder.i_am_a_developer_and_know_this_breaks_on_upgrades that needs to be set to true before it does something for that reason.

Things can break in unstable - nothing new there and unless we hit security issues, new versions will not be back-ported, so that at least gives us to 19.09 to sort out.

> I welcome the progress that has been made, but it doesn't appear to be in good enough shape to compete with other solutions.

What other options (packaged for NixOS) do we have? I personally have very strong reservations about the architectural choices the ZM developers have made, but I am not aware of any real alternative ATM.

> I will open another issue for adding declarative camera support (#54631), because there was another user who also wanted to have that, which should also make this issue smaller.

Declarative camera support is definitely a good idea. I added support for ZM because I needed it and it solves my problem right now (until we need to update of course), but any PR would be very much welcome.
