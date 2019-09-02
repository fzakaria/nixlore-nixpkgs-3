From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Mon, 02 Sep 2019 07:52:01 +0000
Message-ID: <60219.c527042489@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-527042489
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is error log is generated because of:

```
        /* Returns true if the transition from a to b is safe, i.e. that we never transition from unprivileged to
         * privileged files or directories. Why bother? So that unprivileged code can't symlink to privileged files
         * making us believe we read something safe even though it isn't safe in the specific context we open it in. */
```
https://github.com/systemd/systemd/blob/6fd79cca68a170c88e87b5d95cd7a44953df94e2/src/basic/fs-util.c#L663
*/

Note that it's just a warning that is logged. not something that makes fatally fail. But still; it's something worth having a look at.

Poking @aanderse 

I still think that `tmpfiles` is the right approach here. Note that `tmpfiles` is a bit of a deceptive name (because of historic reasons) but is the adviced tool to use if `StateDirectory=` does not suffice to set up state directories for a service  (e.g. when you want to allow state to live outside of `/var/lib`) (See https://github.com/NixOS/nixpkgs/pull/56265 for context)
