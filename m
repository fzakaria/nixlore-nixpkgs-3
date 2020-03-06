From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Journalbeat service fails to start
Date: Fri, 06 Mar 2020 10:16:02 +0000
Message-ID: <70949.c595700079@nixpkgs.nixlore.dev>
In-Reply-To: <70949@nixpkgs.nixlore.dev>
References: <70949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70949#issuecomment-595700079
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue just popped up for me, totally forgot it.
I can not get it to work, for me journalbeat starts and immediately stops without indicating any error.

```nix
journalbeat = {
  enable = true;
  extraConfig = ''
    output.logstash:
      hosts: ["some-host.some-domain.tld:5044"]
      ssl.certificate_authorities: ['/etc/ssl/certs/ca-bundle.crt']
  ''
};
```

With the config generated from this snippet, I succeed the `test config` and `test output` commands.
@azazel75 could you post your working config for me to compare?
