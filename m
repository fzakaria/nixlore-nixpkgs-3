From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: blank UI
Date: Sun, 09 Dec 2018 23:59:37 +0000
Message-ID: <47608.c445587209@nixpkgs.nixlore.dev>
In-Reply-To: <47608@nixpkgs.nixlore.dev>
References: <47608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47608#issuecomment-445587209
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also check your Mesa shader cache in ~/.cache/mesa_shader_cache as
sometimes a Mesa upgrade can leave the cache unusable. Just deleting or
renaming the directory is fine.

On Sun, Dec 9, 2018, 1:44 PM Florian Klink <notifications@github.com> wrote:

> It seems multiple people are affected - @danbst
> <https://github.com/danbst>, what graphics card are you using? Maybe it's
> a driver problem…
>
> What's your opinion on setting LIBGL_ALWAYS_SOFTWARE by default, like
> @yrashk <https://github.com/yrashk> did in yrashk/nix-home@19bf869
> <https://github.com/yrashk/nix-home/commit/19bf8690b39e9d5747823dfbefee8d7e801205e1>?
> It might be a performance hit, but better than the application not working
> for half of the users…
>
> Also opened a support request at Zoom, and pointed them to this issue -
> maybe they have better ways to debug it, as they know how their software
> does opengl…
>
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/47608#issuecomment-445574606>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAH4fLVQCQdL2Ynt9N_JTRj2xU9bEDIHks5u3YQsgaJpZM4XCm4y>
> .
>
