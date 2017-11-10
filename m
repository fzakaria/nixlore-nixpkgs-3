From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] breeze-plymouth: add optional nixos branding, enable for plasma5
Date: Fri, 10 Nov 2017 11:57:59 +0000
Message-ID: <31378.c343455196@nixpkgs.nixlore.dev>
In-Reply-To: <31378@nixpkgs.nixlore.dev>
References: <31378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31378#issuecomment-343455196
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with making it a separate derivation is that if you want to use the nixos branded one with a version, you need to be in a nixos context (like a module) where you have access to the version. So it seems like it *has* to be defined by an override in a module.

I did think about making it the default plymouth theme (IMO it's a lot nicer than the current default one), do you think I should just go ahead and do that?

I think I thought that the `git` suffix on the version was just if you'd built it from a git commit yourself, but I see that it's actually always there. In that case I agree, probably best to use the value of `nixosRelease` instead. I think it's not obvious when the user is on unstable - I could try and match on the string value of `defaultChannel`, but I'd rather not.
