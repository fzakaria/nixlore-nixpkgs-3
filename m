From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup of Rmilter and Rspamd for spam filtering?
Date: Fri, 02 Dec 2016 12:49:33 +0000
Message-ID: <20715.c264447212@nixpkgs.nixlore.dev>
In-Reply-To: <20715@nixpkgs.nixlore.dev>
References: <20715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20715#issuecomment-264447212
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### General rspamd/rmilter usage with NixOS on a mail server

For quickly checking out rspamd/rmilter with postfix you can use the following NixOS config snippet:

```
  services.rspamd.enable = true;
  services.rmilter = {
    enable = true;
    socketActivation = false;
    rspamd.enable = true;
    postfix.enable = true;
  };
```

The config above adds the recommended milter config snippet for rmilter into postfix's main.cf.

You can also integrate rspamc for learning spam and ham for example into dovecot with the antispam plugin like this:

```
  services.dovecot2 = {
    enable = true;
    enableImap = true;
    enablePop3 = false;
    modules = with pkgs; [ dovecot_antispam ];
    extraConfig = ''
      # … other config …

      protocol imap {
        mail_plugins = $mail_plugins antispam
      }

      plugin {
        antispam_backend = mailtrain
        antispam_spam    = Junk
        antispam_trash   = Trash
        antispam_mail_sendmail = ${pkgs.rspamd}/bin/rspamc
        antispam_mail_spam     = learn_spam
        antispam_mail_notspam  = learn_ham
        antispam_mail_sendmail_args = -h;localhost:11334;-P;q1
      }
    '';
  };
```

### Local usage

If you want to use rspamd locally, you just have to enable the service. rmilter is not needed if you don't have to integrate into a MTA that supports the milter protocol. You can use the tool rspamc to talk to rspamd to check mail for spam and learn spam/ham. You can probably set this up in your MUA pretty easily.
