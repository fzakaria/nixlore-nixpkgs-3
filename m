From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Fri, 29 Mar 2019 11:43:45 +0000
Message-ID: <47764.c477968630@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-477968630
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don't think there's any point in including compat/geometry/keycodes/types when it's untested and probably nobody will use it. @laMudri only mentioned it as potential future work, nothing that needs to be done now. So I'd actually like for those to not be part of this PR.

Two other things that need to be changed:
- If possible, make the build fail if you provide an invalid layout, when I tested it with an invalid layout it just built it without problem.
- Add at least a good and extensive example for the layout file option, this will be very useful for people wanting to configure that option.
