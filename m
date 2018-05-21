From: "agreif" <agreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mail tool cannot find opensmtpd sendmail
Date: Mon, 21 May 2018 07:09:55 +0000
Message-ID: <40871.c390572079@nixpkgs.nixlore.dev>
In-Reply-To: <40871@nixpkgs.nixlore.dev>
References: <40871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40871#issuecomment-390572079
X-GitHub-Login: agreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could solve the problem with wrapping sendmail myself:

```
  services.mail.sendmailSetuidWrapper = {
    program = "sendmail";
    source = "${pkgs.opensmtpd}/sbin/smtpctl";
    setuid = false;
    setgid = false;
  };
```

But I leave this issue open, because I think it should happen after the installation of opensmtpd automaticaly ... or I misunderstand the concept?
