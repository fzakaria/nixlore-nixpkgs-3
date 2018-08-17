From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Idempotency problem
Date: Fri, 17 Aug 2018 07:51:00 +0000
Message-ID: <45113.c413787170@nixpkgs.nixlore.dev>
In-Reply-To: <45113@nixpkgs.nixlore.dev>
References: <45113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45113#issuecomment-413787170
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce with system services defined like this
```
  systemd.services.fooa = {
    script = "while true; do echo hello; sleep 10; done";
    wantedBy = [ "multi-user.target" ];
  };
```
