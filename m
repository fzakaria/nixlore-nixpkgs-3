From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: fix license
Date: Sun, 31 May 2020 15:24:35 +0000
Message-ID: <88804.c636485853@nixpkgs.nixlore.dev>
In-Reply-To: <88804@nixpkgs.nixlore.dev>
References: <88804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88804#issuecomment-636485853
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli thanks for the suggestion. I just tried removing all the chrony parts and I do get the same behavior that you describe, suggesting nothing changed in CockroachDB v20.1.

Let me restate my comment in the original post that opened the PR, as it could probably be clearer: with the current test definitions, I'm suspicious that `chronyc waitsync` never finishes, which leads to a timeout starting up any CockroachDB node and therefore running the tests. Removing that `preStart` command made it work, and tests passed in that configuration.

I'm trying other alternative commands to make tests pass. In the meantime, I'm open to other suggestions.
