From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Mon, 11 Jan 2021 17:59:41 +0000
Message-ID: <40878.c758121708@nixpkgs.nixlore.dev>
In-Reply-To: <40878@nixpkgs.nixlore.dev>
References: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-758121708
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got:
```
  programs.zsh.vteIntegration = true;
  programs.bash.vteIntegration = true;
  programs.gnome-terminal.enable = true;
```

However I still seem to run into the same issue, after running `systemctl restart --user gnome-terminal-server`.

As for the old solution - that was sourcing the vte.sh file I had from arch linux. 

---

I also tried:
```
  environment.etc."my-vte/my-vte".source = "${pkgs.gnome3.vte}/etc/profile.d/vte.sh";
```

And sourcing that file with `source /etc/my-vte/my-vte` - that still does not seem to work.
