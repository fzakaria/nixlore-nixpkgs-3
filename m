From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsclient does not work in Nix shells due to changed TMPDIR
Date: Mon, 06 Jul 2020 09:22:27 +0000
Message-ID: <55201.c654119742@nixpkgs.nixlore.dev>
In-Reply-To: <55201@nixpkgs.nixlore.dev>
References: <55201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55201#issuecomment-654119742
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually had this exact issue, and I'm quite happy with my current workflow... Is there any reason why `nix-shell` is creating a custom `/tmp` directory? (maybe related with https://github.com/NixOS/nix/issues/395) If not what is the recommended fix? I guess that emacs is quite popular, so I'm not sure it's that specific... So I'd be in favor of reopenning this issue.

-- EDIT --
I tried to use `direnv` and it seems to solve the problem in a nice way. With home-manager, it's just a matter of putting:

```
  programs.bash.enable = true;
  programs.direnv.enable = true;
  programs.direnv.enableNixDirenvIntegration = true;
```
