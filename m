From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift service doesn't quite work
Date: Sun, 01 Apr 2018 14:12:15 +0000
Message-ID: <38216.c377789523@nixpkgs.nixlore.dev>
In-Reply-To: <38216@nixpkgs.nixlore.dev>
References: <38216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38216#issuecomment-377789523
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me its working as a user service with just 
```
services.redshift = {
  enable = true;
  provider = "geoclue2";
};
```

when I check afterwards with `systemctl --user status redshift.service` I can see the service as running.
A restart of the user session might be necessary for the service to start though.
