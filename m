From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankisyncd, nixos/ankisyncd: init at 2.1.0
Date: Tue, 10 Mar 2020 20:27:51 +0000
Message-ID: <82185.c597298032@nixpkgs.nixlore.dev>
In-Reply-To: <82185@nixpkgs.nixlore.dev>
References: <82185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82185#issuecomment-597298032
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog Thanks for the review - it's great to get feedback so fast! I've taken care of most the issues. I also found a few other minor things, like for example using `cfg.package` instead of  `pkgs.ankisyncd` 

I realize now that I should have pushed the fixes regularly, so it's easier to review, and not squashed and force pushed until the end. Sorry about that.

Regarding `DynamicUser`, this seems like a good idea. If I add `DynamicUser = true`, and leave the `systemd.tmpfiles.rules` and the unit's `User` and `Group` settings as they are, it works. Is that what you were thinking, or did you intend to also avoid specifying the `User` and `Group`?

Without specifying these it seems that the permissions in the `systemd.tmpfiles.rules` are not properly set. The error is `Changing to the requested working directory failed: Permission denied`. Indeed, [the documentation](https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#Mode) says Z lines are ignored for "-".

```
systemd.tmpfiles.rules = [
  "d '${cfg.dataDir}' 0770 - - - -"
  "Z '${cfg.dataDir}' 0770 - - - -"
];

serviceConfig = {
  Type = "simple";
  DynamicUser = true;
  WorkingDirectory = cfg.dataDir;
  ExecStart = "${cfg.package}/bin/ankisyncd";
  Restart = "always";
};
```

I'm wondering if `DynamicUser` is safe in this instance, because the data is persistent. It might be okay if the `systemd.tmpfiles.rules` specify the user and group. Here's what the [DynamicUser= documentation](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser=) has to say about it:

> Care should be taken that any processes running as part of a unit for which dynamic users/groups are enabled do not leave files or directories owned by these users/groups around, as a different unit might get the same UID/GID assigned later on, and thus gain access to these files or directories. 

Do you have any advice on this? I don't have that much experience with systemd units.
