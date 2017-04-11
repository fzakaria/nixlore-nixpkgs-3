From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.scheduling.fcron broken in 17.03
Date: Tue, 11 Apr 2017 07:28:29 +0000
Message-ID: <24814.c293174735@nixpkgs.nixlore.dev>
In-Reply-To: <24814@nixpkgs.nixlore.dev>
References: <24814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24814#issuecomment-293174735
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean something like this:
```
systemd.services.fcron.preStart = ``
  install \
    --mode 0770 \
    --owner fcron \
    --group fcron \
    --directory /var/spool/fcron
  for f in /var/spool/fcron/*.orig; do
    chgrp fcron "$f"
  done
``
```

would fix your problem?
