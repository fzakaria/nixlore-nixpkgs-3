From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-settings-daemon: bypass polkit by using an suid wrapper
Date: Sat, 26 Jan 2019 14:52:19 +0000
Message-ID: <54584.c457837187@nixpkgs.nixlore.dev>
In-Reply-To: <54584@nixpkgs.nixlore.dev>
References: <54584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54584#issuecomment-457837187
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like a sensible pair of commits to me! I have not tested it yet though and I could well have missed important details.
> 
> I have this vague feeling that the entire preFixup hook should only happen when the NixOS module is what's using the gsd package, since otherwise there's no /run/wrappers copy of the helper. I'm not sure if Hydra would build and cache the wrapped version then though? Either way, I wouldn't block merging this PR over that question.

I'll try to test this later today. I've abused debugging features like this in the past and it generally goes well.
