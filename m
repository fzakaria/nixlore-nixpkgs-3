From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impressive broken
Date: Wed, 20 Sep 2017 07:48:04 +0000
Message-ID: <23980.c330772971@nixpkgs.nixlore.dev>
In-Reply-To: <23980@nixpkgs.nixlore.dev>
References: <23980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23980#issuecomment-330772971
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that works, thanks for the input! However, this *should* not be the only way it works — particularly because myEnvFun is deprecated in favour of nix-shell. I'll see if I can fix the packaging.

EDIT: `nix-shell -p impressive gcc --run "impressive somepresentation.pdf"` works. So it'll be because ctypes uses gcc to discover library paths, which is a little insane IMHO but hey. I'll add a step in the patchPhase which inserts the full path to the SDL library rather than using ctypes's discovery.
