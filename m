From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postfix
Date: Sat, 23 May 2015 10:57:02 +0000
Message-ID: <7915.c104882091@nixpkgs.nixlore.dev>
In-Reply-To: <7915@nixpkgs.nixlore.dev>
References: <7915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7915#issuecomment-104882091
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see ... yes, fixing that issue needs a modification of the existing config rather than appending to it. You are right.

Personally, I use spamassasin via procmail:
```
environment.etc = [
  {
    target = "procmailrc";
    source = pkgs.writeText "procmailrc" ''
      # generated global procmail configuration -- do not edit

      DEFAULT="/var/spool/mail/$LOGNAME"
      DROPPRIVS="yes"

      :0fw
      * < 512000
      | ${pkgs.spamassassin}/bin/spamc
    '';
  }
];

services.postfix.extraConfig = ''
  mailbox_command = ${pkgs.procmail}/bin/procmail
'';
```
