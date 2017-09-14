From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Thu, 14 Sep 2017 17:17:00 +0000
Message-ID: <29295.c329549765@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#issuecomment-329549765
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I addressed everything with the new commit. Here are (somewhat long) list of concerns I have with relation to this code:

1. I'm not sure that additional explanations in description of `extraGitoliteRc` are necessary.

2. How do I properly add an assert to the module definition, to ensure that module options are compatible? I wanted to add `assert (cfg.manageGitoliteRc || cfg.extraGitoliteRc == "");` to the definition of `config` after `mkIf cfg.enable`, but it resulted in infinite recursion. Currently this assert is in the definition of `systemd.services."gitolite-init"`, which looks quite unnatural (it isn't about the `gitolite-init` service, it's about the entire module), but at least it works. Is there a better way? Is it possible to attach a error message to the assert?

3. I'm confused by the way systemd's journal is shown. In my terminal (110 characters width), when the `gitolite-init` service issues the warning that I added, almost half of the terminal width is occupied with auxilary information, so I only see 50 characters for the actual message:

```
Sep 14 19:49:06 nixos gitolite-init-start[14074]: Alternatively, you can set services.gitolite.manageGitoliteR
```

I can use the right arrow key to see the remainder of overlong lines, but it's very hard to read the log if I have to scroll the screen left and right for each line I read.

For now, I limited the width of message lines to ~50 characters so that they would fit in my terminal, but this is obviously non-optimal: (1) this way, the message takes 11 lines which seems too much, (2) users will have different terminal width, for some 50-character lines will be too long, for some they will be too short. Unless I'm missing something and there is a better way to access systemd logs, it looks like I can't format the warning message in a way that would be convenient for most users. Do you have any recommendation of what to do here?
