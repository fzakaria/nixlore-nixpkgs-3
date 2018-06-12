From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add git sync
Date: Tue, 12 Jun 2018 14:03:06 +0000
Message-ID: <41876.c396600870@nixpkgs.nixlore.dev>
In-Reply-To: <41876@nixpkgs.nixlore.dev>
References: <41876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41876#issuecomment-396600870
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvanMalison You could build it in a more restricted way:

```
nix-build --option sandbox true --option restrict-eval true -A git-sync -K
```

Can you change the commit message to say "git-sync: init at 20151024"?

I think xeji is right about the file location too.
