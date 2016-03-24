From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] Use fix and extend function for all-packages.nix
Date: Thu, 24 Mar 2016 19:51:24 +0000
Message-ID: <14000.c200990793@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000#issuecomment-200990793
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @zimbatm , @aszlig and @vcunat for reporting the typos while reviewing the commits :)

@zimbatm 

> It's not clear to me what the issue is. Does it cause an error or just changes the derivation hash ? What do you do to reproduce the issue ?

I tested to clone `rr` expression in my `config.nix` file, and renaming it `rr4` to make sure I do not get the old one, and checked the hash of the derivation with `nix-instantiate ./ -A rr4`.  I was able to evaluate both fine, but got different hashes.

Then I compared the hash with the hash of the derivation of `nix-instantiate ./ -A rr`, before and after this patch series. I got a different result for the base branch, and an identical result of this branch.

This is why I mentioned that I am not going to fix this issue, as I get the same behaviour in `config.nix` as-if the package was written in `all-packages.nix`.

```
base-branch$ nix-instantiate ./ -A rr4
/nix/store/gbg1jpm6nb8z2kcgjm0qw8ysy56z0a6j-rr-4.2.0.drv
base-branch$ nix-instantiate ./ -A rr
/nix/store/y7xqd9i08f09nhqz8ypfhv4jcy6dr1ym-rr-4.2.0.drv
fix-extend$ nix-instantiate ./ -A rr4
/nix/store/y7xqd9i08f09nhqz8ypfhv4jcy6dr1ym-rr-4.2.0.drv
fix-extend$ nix-instantiate ./ -A rr
/nix/store/y7xqd9i08f09nhqz8ypfhv4jcy6dr1ym-rr-4.2.0.drv
```
