From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime.denshi: init at 3.10.5
Date: Sat, 28 Feb 2026 22:03:44 +0000
Message-ID: <494341.c3978071688@nixpkgs.nixlore.dev>
In-Reply-To: <494341@nixpkgs.nixlore.dev>
References: <494341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494341#issuecomment-3978071688
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260228220344.e2G7trlGGeGbxGJLbiXMeuR_EG1l2_HKPUwzOw20-Es@z>

I got it to build successfully on darwin somehow. However, since I don't have a mac for testing, I cannot guarantee that the ouput actually works. Therefore, do test basic functionality before approving.

The key addition was adding `-c.mac.identity=null` to `electron-builder`, it seems to disable signing and is also what other packages here have done. See here as an example:
https://github.com/NixOS/nixpkgs/blob/9ca27464f564332d23446fb6c130238ac5a2204c/pkgs/by-name/bl/blockbench/package.nix#L59-L63

The rest was adapting everything to darwin which I copied from other similar packages. Again, I don't know whether any of it is correct so I would really appreciate it if someone could test functionality.

Also to explain why it is only for x86_64-linux and aarch64-darwin, those two are what upstream does releases and provides electron sources for, therefore they are the only ones supported.

Other than that, I'm open to any nitpicks before getting this merged. And I'll mention this once again, if using the appimage/dmg releases would be preffered, I do have the derivations ready for those as well. Since there should be no functionality differences now, it's just a matter of choice at this point.
