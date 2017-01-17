From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Tue, 17 Jan 2017 10:45:38 +0000
Message-ID: <21943.c273102608@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-273102608
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hell, this doesn't even seem much more complicated in concept than the old
way; it's just different and needs a few refactors to support it nicely,
that I'm willing to do.
On Tue, Jan 17, 2017 at 05:44 Daniel Peebles <pumpkingod@gmail.com> wrote:

> It's not just EC2. None of the major cloud providers (GCE, Azure, etc.)
> do, and I can't really argue with a straight face to companies that they
> should send their compute loads to another country (Hetzner) because NixOS
> decided to use VMs for simplicity where everything else they run works fine
> on their current provider.
> On Tue, Jan 17, 2017 at 05:40 Domen Kožar <notifications@github.com>
> wrote:
>
> The slowness comes from the fact that EC2 doesn't use nested
> virtualization. This is hurting me as well, having 1h cycles to deploy a
> change is painful. With this and some improvements to image generation we
> could get down to a few minutes.
>
> I wonder what @obadz <https://github.com/obadz> think about this :)
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-273100941>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKP5SUDne3IFyOnJgsH7UBUgUlUEJSks5rTJqpgaJpZM4LlNZN>
> .
>
>
