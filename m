From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager cannot save settings anymore
Date: Wed, 30 Apr 2014 19:33:57 +0000
Message-ID: <2448.c41839807@nixpkgs.nixlore.dev>
In-Reply-To: <2448@nixpkgs.nixlore.dev>
References: <2448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2448#issuecomment-41839807
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh... I was writing a reply and ran `nixos-rebuild` back-in-time (systemd 212 -> systemd 203 probably). NixOS restarted my displayManager and I lost the text :/

Anyway...

@lethalman: Oops, yes, you're right about GSETTINGS_SCHEMAS_PATH. Sorry for confusing them. But note that the virt-manager wrapper sets GSETTINGS_SCHEMA_DIR (apparently, only the virt-manager and gvfs expressions do that).

Adding `environment.systemPackages = [ pkgs.gnome3.dconf ];` fixes it. Thanks!

It's weird that it worked before though. I didn't change desktop config or anything like that on this machine.

Last time virt-manager was updated, in commit 413ebfb2469b394a4f4d48ba3567be3c68344722, I explicitly tested persistence of its settings, as can be seen from the commit message. But there was probably a last minute rebase from the channel commit and onto master, which _could_ have affected the test. But I think I also tested virt-manager after the binary channel was updated.

@shlevy: I'd like to keep the issue open until I find out what happened (or get bored). I'm doing a bisect in 413ebfb2469b394a4f4d48ba3567be3c68344722..master now.
