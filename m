From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Mon, 21 May 2018 21:10:32 +0000
Message-ID: <40878.c390783937@nixpkgs.nixlore.dev>
In-Reply-To: <40878@nixpkgs.nixlore.dev>
References: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-390783937
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would something like the following work?

```nix
environment.etc = {
  "profile.d/vte.sh" = {
    source = "${pkgs.gnome3.vte}/etc/profile.d/vte.sh";
  };
};
```

This global solution is not very nice but I am not sure how to address it correctly.
