From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: unset GDK_PIXBUF_MODULE_FILE
Date: Wed, 30 Dec 2026 22:51:39 +0000
Message-ID: <609586.c8237160733@nixpkgs.nixlore.dev>
In-Reply-To: <609586@nixpkgs.nixlore.dev>
References: <609586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609586#issuecomment-8237160733
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've indeed also fixed this in rofi on my end using

```nix
{
  programs.rofi.settings = {
    drun.gio-launch = false;
    run-command = "systemd-run --user --collect --quiet --same-dir --expand-environment=no --property=ExitType=cgroup -- {cmd}";
  };
}
```

but I don't know if this makes sense for every user, so I thought it was easier to PR this fix instead. It's not meant as an exhaustive fix, just fixing that one icon bug, and there was precedent in that wrapper for unsetting environment variables. 🤷
