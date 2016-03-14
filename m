From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure that we can evaluate the platform attribute of ocaml packages.
Date: Mon, 14 Mar 2016 11:08:26 +0000
Message-ID: <13897.c196261699@nixpkgs.nixlore.dev>
In-Reply-To: <13897@nixpkgs.nixlore.dev>
References: <13897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13897#issuecomment-196261699
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp it looks like only 3.08.0 and 3.10.0 are missing the platforms meta attribute. Adding only Linux seems correct since all subsequent versions support Linux + Darwin but also require a patch for Darwin support. I made a patch (tested) to fix those if you want to steal it: ec7303cbfabbfbb3b2a13319e59f85c4bd3ea008

I don't know hydra well enough to understand the implications of doing this change so it's really up to you. Let me know which route you prefer.
