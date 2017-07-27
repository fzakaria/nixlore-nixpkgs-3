From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Thu, 27 Jul 2017 11:17:51 +0000
Message-ID: <27224.c318333714@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#issuecomment-318333714
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The situation with _Configure KMail_ is even weirder.

it works when kmail is started from KRunner or `xterm`, but not if it is started from konsole.

And sending mails does not work yet because the kio plugin for smtp is not found.
```
akonadi_maildispatcher_agent(589)/kf5.kio.core unknown: couldn't create slave: "klauncher said: Kon de plug-in 'kf5/kio/smtp' niet vinden.\n
```

I've now made one adaptation to my environment which makes this all work.

`~/.config/plasma-workspace/env/env.sh`
```
export KDE_FORK_SLAVES=1
```
