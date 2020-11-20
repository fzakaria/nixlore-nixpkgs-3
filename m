From: "anm" <anm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitk does not run
Date: Fri, 20 Nov 2020 01:16:44 +0000
Message-ID: <86003.c730764769@nixpkgs.nixlore.dev>
In-Reply-To: <86003@nixpkgs.nixlore.dev>
References: <86003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86003#issuecomment-730764769
X-GitHub-Login: anm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for investigating this. `xrdb -remove` does not work for me. It seems that I get the same error so I guess this font is used as a default anyway. The following workaround does work though, where I picked a random font that does not have a space in the name:
`echo "*font: xft:LucidaBright" | xrdb -merge`

I have now encountered the same bug, and workaround, when running puredata which also uses Tk.
