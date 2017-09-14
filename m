From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Thu, 14 Sep 2017 19:15:12 +0000
Message-ID: <29295.c329581688@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#issuecomment-329581688
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure that additional explanations in description of extraGitoliteRc are necessary.

I think it's fine.

> How do I properly add an assert to the module definition, to ensure that module options are compatible? I wanted to add assert (cfg.manageGitoliteRc || cfg.extraGitoliteRc == ""); to the definition of config after mkIf cfg.enable, but it resulted in infinite recursion. Currently this assert is in the definition of systemd.services."gitolite-init", which looks quite unnatural (it isn't about the gitolite-init service, it's about the entire module), but at least it works. Is there a better way? Is it possible to attach a error message to the assert?

Example NixOS assert:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/lighttpd/default.nix#L212..L223

> I'm confused by the way systemd's journal is shown. In my terminal (110 characters width), when the gitolite-init service issues the warning that I added, almost half of the terminal width is occupied with auxilary information, so I only see 50 characters for the actual message:
> [...]
> Unless I'm missing something and there is a better way to access systemd logs, it looks like I can't format the warning message in a way that would be convenient for most users. Do you have any recommendation of what to do here?

Perhaps reduce the size of the message. Maybe instead of having a large message, simply point users to "man configuration.nix" and the "manageGitoliteRc" option?
