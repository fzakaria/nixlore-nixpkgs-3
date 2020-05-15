From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skopeo: 0.2.0 -> 1.0.0, don't set policy and tmpdir during build
Date: Fri, 15 May 2020 08:40:54 +0000
Message-ID: <87821.c629110746@nixpkgs.nixlore.dev>
In-Reply-To: <87821@nixpkgs.nixlore.dev>
References: <87821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87821#issuecomment-629110746
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think Skopeo should work out of the box without having to specify any specific arguments, excepting for security reasons.

I think `skopeo` disregarding the NixOS managed `/etc/containers/policy.json` without communicating that to the user could perhaps be called a security issue.

> We should instead work on Skopeo to improve its current configuration file management: they are working hard on rootless stuffs but a root account is required to use Skopeo out-of-the-box

I agree with this, if they change this upstream in a consistent way for all of the tools that would be good. 

However I see this as a inconsistency that we should resolve as we are the ones that are setting the policy at build time causing `/etc/containers/policy.json` to be ignored by `skopeo` while the other tools respect it and actually require it to function.

I think we should just accept that it doesn't work out of the box.
