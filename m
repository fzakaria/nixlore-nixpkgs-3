From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eksctl: init at 0.1.35
Date: Thu, 13 Jun 2019 04:01:31 +0000
Message-ID: <63041.c501539744@nixpkgs.nixlore.dev>
In-Reply-To: <63041@nixpkgs.nixlore.dev>
References: <63041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63041#issuecomment-501539744
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if we replace the `buildPhase` with
```
  subPackages = [ "cmd/eksctl" ];

  buildFlags = ''
    -ldflags=-c
    -ldflags=-w
    -tags netgo
    -tags release
  '';
```

it does exactly what you want.
I just couldn't get the `ldflags` and `tags` to combine as one argument each.
