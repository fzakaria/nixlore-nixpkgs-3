From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.zsh.syntax-highlighting: support custom highlighting patterns
Date: Tue, 02 May 2017 15:55:29 +0000
Message-ID: <25323.c298677952@nixpkgs.nixlore.dev>
In-Reply-To: <25323@nixpkgs.nixlore.dev>
References: <25323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25323#issuecomment-298677952
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good point, I solved it by writing assertion expressions.
I might have some time to work on that at the end of the week :-)

> On 2 May 2017, at 5:53 PM, Charles Strahan <notifications@github.com> wrote:
>
> This is great!
>
> Would it, perhaps, make a bit more sense to make the option take an attr-set, though?
>
> {
>   # ...
>   programs.zsh = {
>     enable = true;
>
>     syntax-highlighting = {
>       enable = true;
>       highlighters = [ "main" "pattern" ];
>       patterns = {
>         "rm -rf *" = "fg=white,bold,bg=red";
>       };
>     };
>   };
>
> }
> Presumably, the pattern should be unique anyway.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
