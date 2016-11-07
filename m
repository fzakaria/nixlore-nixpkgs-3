From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cjdns: Improving systemd unit description
Date: Mon, 07 Nov 2016 06:34:56 +0000
Message-ID: <20177.c258757659@nixpkgs.nixlore.dev>
In-Reply-To: <20177@nixpkgs.nixlore.dev>
References: <20177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20177#issuecomment-258757659
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
systemctl list-dependencies sleep.target --reverse --type=target --all 
sleep.target
● ├─systemd-hibernate.service
● │ └─hibernate.target
● ├─systemd-hybrid-sleep.service
● │ └─hybrid-sleep.target
● └─systemd-suspend.service
●   └─suspend.target
```

Depending on `sleep.target` should suffice, since the other three will pull in `sleep.target`
