From: "Soft" <Soft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mix incompatbile Qt library after commit af6b20c (release 18.09)
Date: Mon, 25 Feb 2019 17:56:01 +0000
Message-ID: <55994.c467111525@nixpkgs.nixlore.dev>
In-Reply-To: <55994@nixpkgs.nixlore.dev>
References: <55994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55994#issuecomment-467111525
X-GitHub-Login: Soft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, this was a mean one (at least for me):
> 
> I checked the output of `nix-store -qR ~/.nix-profile |grep qt` and still saw references to 5.11.1 qt library versions. In my case, it was older versions of `qdirstat` and `smplayer` which I had installed a while ago via `nix-env`.
> 
> After running `nix-env -u --eq` the problem was gone.
> 
> It seems that somehow older qt library versions still installed in the user profile leak into kde startup. (cc @ttuegel)

This was indeed the issue in my case and the proposed solution solved the problem.
