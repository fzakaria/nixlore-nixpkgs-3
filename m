From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useOSProber fails to detect (LVM-installed) OSes
Date: Thu, 02 Jan 2020 21:00:57 +0000
Message-ID: <76690.c570347068@nixpkgs.nixlore.dev>
In-Reply-To: <76690@nixpkgs.nixlore.dev>
References: <76690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76690#issuecomment-570347068
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice finding!
Then you can add the package containing `lvs` to this list:

https://github.com/NixOS/nixpkgs/blob/eab4ee0c27c5c6f622aa0ca55091c394a9e33edd/pkgs/tools/misc/os-prober/default.nix#L54

And the problem should be solved. Feel free to make a PR :)

I have already seen the warnings about memory, so at least they are not a regression. I have no idea what they mean.
