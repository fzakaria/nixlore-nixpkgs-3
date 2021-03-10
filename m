From: "worldofgeese" <worldofgeese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Wed, 10 Mar 2021 14:56:14 +0000
Message-ID: <83770.c795549487@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-795549487
X-GitHub-Login: worldofgeese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the declarative solution I'm using as a stopgap:
```
  # Ensure postgres can create a lockfile where it expects
  system.activationScripts = {
      postgresqlMkdir = {
        text = "mkdir -p /run/postgresql && chmod o+w /run/postgresql";
        deps = [];
      };
   };
```
