From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Sun, 14 Oct 2018 18:26:24 +0000
Message-ID: <48337.c429649890@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-429649890
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe The etag header has some semantics about how browsers should treat the value. Does this patch follow those rules?

Sent from my iPhone

> On Oct 14, 2018, at 2:23 PM, Graham Christensen <notifications@github.com> wrote:
>
> +1 let’s include it right in nixpkgs.
>
> Sent from my iPhone
>
> > On Oct 14, 2018, at 10:09 AM, Yegor Timoshenko <notifications@github.com> wrote:
> >
> > @yegortimoshenko commented on this pull request.
> >
> > In pkgs/servers/http/nginx/generic.nix:
> >
> > > @@ -17,6 +17,12 @@ stdenv.mkDerivation {
> > inherit sha256;
> > };
> >
> > + patches = [
> > + (fetchpatch {
> > Maybe. @grahamc, what do you think?
> >
> > —
> > You are receiving this because you were mentioned.
> > Reply to this email directly, view it on GitHub, or mute the thread.
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
