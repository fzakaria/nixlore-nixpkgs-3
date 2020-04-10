From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Fri, 10 Apr 2020 11:49:52 +0000
Message-ID: <61923.c611997139@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-611997139
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran I assure you that after multiple lengthy video calls, chats, and time spent contemplating the issue neither @flokli nor myself view this change as a mistake and are having a hard time admitting so. We simply have a different opinion than yours.

I'd also like you to know I have spent more than a non trivial amount of time discussing the discussion in this thread with various community members and I don't feel "good" about where we are at. While I hold my position I really am regretting how this thread and change make you feel. I don't intend to trivialize your opinion.

After spending some more time understanding your position and goals I wonder if this solution is adequate for you:
```
services.postgresql.initialScript = ''
# put this in a secret file instead of your configuration.nix
select 'create role gitea with encrypted password s3cr3t nocreatedb nocreaterole login' where not exists (select from pg_roles where rolname = 'gitea')\gexec
select 'create database gitea owner gitea' where not exists (select from pg_database where datname = 'gitea')\gexec
'';
```
It has the downside of being more verbose, but it does satisfy other criteria for a solution you mentioned so far. To be fair NixOS gives you the tool to create your own system user `git` but doesn't create it for you in this module because you are doing something "custom" - the same logic could be applied here.
