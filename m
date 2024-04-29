From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Mon, 29 Apr 2024 20:06:37 +0000
Message-ID: <8567.c2083568391@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-2083568391
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand that it was just too space inefficient (20x) to be considered: [#8567 (comment)](https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-133393592)

That's not what their comment said. It said that it's feasible because such size increases are tolerable for sources and I agree with that. It's not great (obviously) but a worthwhile trade-off that only affects the src.  

> As I understand, the reason for why we are where we are now is because 1) Git indeed has not made any promises about deterministically creating repositories, even when sticking to a single Git version; 2) future versions of Git may change the repository creation code, e.g. by switching to a new pack file format.

That may indeed be the case currently but I see at least a possibility of getting upstream to provide that feature. Has anyone asked upstream git whether they'd consider adding a guaranteed stable representation of a git object?

> If not, why not create our own?

Sure but it might be worthwhile to involve upstream or even do the work upstream.
