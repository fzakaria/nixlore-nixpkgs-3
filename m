From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Wed, 25 Jan 2017 19:35:11 +0000
Message-ID: <16654.c275209608@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275209608
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh most importantly: the build should succeed. The merging of the setuid and setcap wrapper logic is a risky change because it's touching and disturbing the legacy `setuid-wrapper` logic and behaviors which means it's possible (my) human error may have disturbed something so the existing setuid wrappers should be double checked.

To ensure `setcap-wrapper` is behaving correctly, one can check the wrapped `ping` executable. That is the _only_ program I've switched from `setuid-wrapper` to `setcap-wrapper` and it's fairly easy to see if the caps are being correctly set.

For backwards compat, kernel versions not supporting the ambient bit should be tested too - I did that test in my original PR so I don't know if it's really that necessary to exercise it as I don't know how many people are using older kernels...
