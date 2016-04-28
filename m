From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Thu, 28 Apr 2016 19:31:48 +0000
Message-ID: <14907.c215537332@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-215537332
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have time right now to implement this by myself, but the args for the substitution function can be gathered like this:
``` bash
args=()
while IFS= read -r -d '' varname; do
  args+=("--subst-var" "$varname")
done < <(env -0 | cut -d= -f1 -z)
```
