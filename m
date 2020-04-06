From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Mon, 06 Apr 2020 03:02:37 +0000
Message-ID: <61923.c609541521@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-609541521
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran that makes sense. While the documentation wasn't enough to explain the changes required in your case, fortunately the "fix" is quite trivial so we can get you back to using the most recent version of the module.

I assume all you need to do is set `createDatabase` to `false` and everything else should remain the same. Your config should likely look like this to work, similar to what you currently have:
```
database = {
  type = "postgres";
  name = "gitea";
  user = "git";
  passwordFile = ...;
  createDatabase = false;
};
```

Since you have an existing install the `createDatabase` is no longer required as the database has already been created.

Please let me know if this works out or not.
