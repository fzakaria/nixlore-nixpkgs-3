From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of go 1.13
Date: Tue, 05 May 2020 21:45:55 +0000
Message-ID: <86036.c624323721@nixpkgs.nixlore.dev>
In-Reply-To: <86036@nixpkgs.nixlore.dev>
References: <86036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86036#issuecomment-624323721
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sweet - thanks for the info :) reading the go issue issue, it looks like
upstream has decided not to fix it. I'll poke the code tonight to see if I
can get a patch for it to work on 1.14. I'm thinking about changing the
decoder to an empty interface, checking if it's an empty strong, if not
decoding it as a number. Or maybe seeing if a pointer to a number can
decode "" as nil.

Re: right speed - I think it's good to not keep old versions of software
around if they're not needed for a build purpose. If we need them to build
we need them to build, but if we don't it's not worth having Hydra build it
even if it is technically within the support window.

On Tue, May 5, 2020, 17:11 1000101 <notifications@github.com> wrote:

> I'll take a look at that pr tonight - if something doesn't work on go 1.14
> we should ensure that we have an updated bug report to go :). Do you happen
> to know how to repro the failure? Just run it?
>
> @c00w <https://github.com/c00w> yes, just run it, but you'd have to
> provide configuration files and a backend to run it with. I'm trying to
> push this forward so we could implement it a module, package was just the
> first, intermediary, step.
>
> FYI this is how the incompatibility "bug" looks like:
>
> blockbook -blockchaincfg=/root/blockchaincfg.json -datadir=/opt/blockbook/data/db -sync -internal=:9030 -public=:9130 -explorer= -dbcache=1073741824
>
> E0505 21:01:46.455691    1140 blockbook.go:369] rpc: json: invalid number literal, trying to unmarshal "\"/Satoshi:0.19.0.1/\ <http://0.19.0.1/%5C>"" into Number Retrying...
>
> The problem, with a lengthy discussion, is described here: golang/go#37308
> <https://github.com/golang/go/issues/37308>
>
> Historically, we haven't done a good job of keeping up to date on go (we
> migrated off 1.12 last week, 3 months after it was deprecated), so I'm
> trying to move everything forward onto the latest release as much as
> possible.
>
> I understand and totally agree. You did a great job cleaning up 1.12 since
> it reached EOS but removing 1.13 seems to be a bit rushed.
>
> If we need to add go 1.13 back it's a pretty simple diff, but we should
> only do it if it's actually an upstream bug :).
>
> I've already reported it to upstream, they are aware of it and said they
> make sure the app is rewritten until 1.13 reaches EOS but until then, I'd
> like to keep the package working.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/86036#issuecomment-624308435>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADWWN3YDZ77VF3KVGXNEUTRQB6IDANCNFSM4MRCCPTA>
> .
>
