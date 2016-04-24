From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Two slashes in URL which should be one slash
Date: Sun, 24 Apr 2016 15:48:40 +0000
Message-ID: <14948.c213987513@nixpkgs.nixlore.dev>
In-Reply-To: <14948@nixpkgs.nixlore.dev>
References: <14948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14948#issuecomment-213987513
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Apr 24, 2016, at 05:17 PM, 0xABAB wrote:

> @joachifm The problem is that there is end-user visible URLs which look
> wrong; no human would ever enter that. If I have to explain this further,
> I think you just lack the engineering quality of "taste". 
> 
> In case you are wondering why double slashes might be wrong, see my
> recent "NixOS doesn't boot" issue.
> 
> It is ridiculous to phrase this as an optimization. 
> 
> Programming wise doing `head + '/' + tail` is also amateur programming (I
> didn't check whether this is really being done, but I really hope not).
> It would _never_ enter any of the codebases I am responsible for. 
> 
> I actually find it surprising (and highly annoying) that anyone can
> disagree on this. Let's hope you don't have too much influence in this
> project. 

Relevant code is here:
https://github.com/NixOS/nix/blob/master/scripts/nix-channel.in#L134

You might have had a point if the URLs were generated for any other
purpose than to be fed directly into curl. This isn't about optimization,
it's about what to spend programmer time on.

EDIT: removed non-constructive language, I'm sorry about that.
