From: "bernardpaulus" <bernardpaulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_=E2=80=98/nix/var/nix/profiles/per-user/username?= =?utf-8?q?=E2=80=99_is_not_a_symlink?=
Date: Sat, 27 May 2023 19:20:29 +0000
Message-ID: <12244.c1565656949@nixpkgs.nixlore.dev>
In-Reply-To: <12244@nixpkgs.nixlore.dev>
References: <12244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12244#issuecomment-1565656949
X-GitHub-Login: bernardpaulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also got this running `nix-env -iA nixpkgs.bsdgames` [:pill:](https://nixos.org/guides/nix-pills/garbage-collector.html) 

deleting (*) `/nix/var/nix/profiles/per-user/username` solved the issue... for now

--

(*) I didn't delete the directory, nor the file in it, I just moved to a temporary folder:

      $ ls -l nix_var_nix_profiles_per-user/username/
      total 0
      -rw-rw-r-- 1 username username 0 Apr 13 18:06 profile
