From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: fix runtime behavior
Date: Wed, 01 Feb 2017 10:22:56 +0000
Message-ID: <22338.c276622098@nixpkgs.nixlore.dev>
In-Reply-To: <22338@nixpkgs.nixlore.dev>
References: <22338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22338#issuecomment-276622098
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pg:psql` did not work as it [expects `psql` on the local machine](http://stackoverflow.com/a/30438750/2538771) and the wrapper did not find it.

```
heroku pg:psql --app blah
---> Connecting to DATABASE_URL
sh: psql: command not found
```

Added a commit that includes psql in the env.
