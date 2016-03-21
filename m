From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Let the postfix package to use be customized
Date: Mon, 21 Mar 2016 10:23:43 +0000
Message-ID: <14101.c199213786@nixpkgs.nixlore.dev>
In-Reply-To: <14101@nixpkgs.nixlore.dev>
References: <14101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14101#issuecomment-199213786
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for a unified approach. Ideally, I'd prefer to actually just set `withPgSQL` in the `configuration.nix` file and not have to deal with explicitly overriding packages. The whole `withXXX` concept was quite hard to get working.

Yet the `package` approach allows to write the services in a more compact fashion:

```
services.postfix {
  enable = true;
  package = pgks.postgres.override { withPgSQL = true };
  hostname = "...";
  ...
}
```
