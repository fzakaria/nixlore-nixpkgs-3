From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydron: replace deprecated usage of PermissionsStartOnly
Date: Sat, 25 May 2019 12:46:20 +0000
Message-ID: <62050.c495915813@nixpkgs.nixlore.dev>
In-Reply-To: <62050@nixpkgs.nixlore.dev>
References: <62050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62050#issuecomment-495915813
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chiiruno I ran minimal tests against this to check if the service would boot on an existing install. I have concerns about this:
```
-        "connection": "user=hydron password=${cfg.password} dbname=hydron sslmode=disable"
+        "connection": "user=hydron password=${cfg.password} host=/run/postgresql dbname=hydron sslmode=disable"
```
Is the underlying `go` library smart enough to fallback to password if socket authentication doesn't work all the time? Initial tests say yes, but I'll need someone familiar with the application to do thorough testing.

Also make special note that unless you're running unstable you will likely have to change the `host=/run/postgresql` to `host=/tmp` as the location of the socket file has changed since 19.03.
