From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd journal is no longer readable by users in "systemd-journal" group
Date: Sun, 28 Dec 2014 12:37:09 +0000
Message-ID: <2865.c68206016@nixpkgs.nixlore.dev>
In-Reply-To: <2865@nixpkgs.nixlore.dev>
References: <2865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2865#issuecomment-68206016
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even the latest systemd (v218-290-g94b5088) has the same recommendation for setfacl as we use in NixOS:

```

        During runtime, the journal daemon requires the
        "systemd-journal" system group to exist. New journal files will
        be readable by this group (but not writable), which may be used
        to grant specific users read access.

        It is also recommended to grant read access to all journal
        files to the system groups "wheel" and "adm" with a command
        like the following in the post installation script of the
        package:

        # setfacl -nm g:wheel:rx,d:g:wheel:rx,g:adm:rx,d:g:adm:rx /var/log/journal/
```

Why/when did systemd/journald stop giving read permissions to group systemd-journal in /var/log/journal/?
