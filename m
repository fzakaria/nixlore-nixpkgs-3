From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs infrastructure tracking issue
Date: Wed, 25 Mar 2020 06:00:17 +0000
Message-ID: <66303.c603656636@nixpkgs.nixlore.dev>
In-Reply-To: <66303@nixpkgs.nixlore.dev>
References: <66303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66303#issuecomment-603656636
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into an issue similar to https://github.com/NixOS/nixpkgs/issues/66303#issuecomment-520575515 while testing Emacs 27.0.90. In this case, some package is pulling in `seq` from ELPA and byte-compiling against it instead of the built-in `seq` feature. This results in an infinite recursion at startup, because `seq-subseq` used to delegate to `cl-subseq`, but now `cl-subseq` calls the former.

In this case, I *don't* want `seq` to be pulled in from ELPA, so there would need to be some mechanism to prefer built-in packages if available.
