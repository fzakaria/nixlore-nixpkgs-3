From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skopeo: 0.2.0 -> 1.0.0, don't set policy and tmpdir during build
Date: Fri, 15 May 2020 09:28:47 +0000
Message-ID: <87821.c629133612@nixpkgs.nixlore.dev>
In-Reply-To: <87821@nixpkgs.nixlore.dev>
References: <87821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87821#issuecomment-629133612
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should instead work on Skopeo to improve its current configuration file management: they are working hard on rootless stuffs but a root account is required to use Skopeo out-of-the-box

This is a very good longer term goal, but in the mean time setting the policy to a built-in causing Skopeo to ignore `/etc/containers/policy.json` is the wrong call and completely inconsistent with the rest of the libpod/libcontainer ecosystem.

This issue is about more than just Skopeo, and more than just this one file. See https://github.com/containers/libpod/issues/6053.
