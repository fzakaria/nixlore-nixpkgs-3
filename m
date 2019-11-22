From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Plasma NixOS tests
Date: Fri, 22 Nov 2019 17:24:14 +0000
Message-ID: <73876.c557619732@nixpkgs.nixlore.dev>
In-Reply-To: <73876@nixpkgs.nixlore.dev>
References: <73876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73876#issuecomment-557619732
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After giving it some more thought, consumers would be using the
libraries directly as supplied through `(libsForQt5.)callPackage` so I
would not bother keeping the arguments. It should be pretty easy to
figure out the cause for someone who is deliberately overriding it
directly.

What we should not do is point the aliases to the Qt5 versions – they
are fundamentally different packages. I think changing the aliases to
throw should work here.

On Fri, 22 Nov, 2019 at 07:11, worldofpeace <notifications@github.com>
wrote:
> Here were my changes
>
> https://github.com/NixOS/nixpkgs/compare/c9ab4901720f470c6bd9cf75563bd186370c3caa..9b236c2d567461076a83abb05629f7f6d03eb886
> There was already a todo to remove it completely, so I added aliases
> and removed the qt4 versions and options. @jtojnar I think you kept
> the arguments to fail gracefully, it kinda sucks we don't have a nice
> thing like aliases like this. What do you think about keeping withQt4
> but instead asserting it to be false, with an assertMsg like Qt4
> support has been removed. Please remove withQt4?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
