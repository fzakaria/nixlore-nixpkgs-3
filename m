From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iconpack-obsidian: init at 4.0.1
Date: Mon, 07 May 2018 13:03:25 +0000
Message-ID: <39941.c387057547@nixpkgs.nixlore.dev>
In-Reply-To: <39941@nixpkgs.nixlore.dev>
References: <39941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39941#issuecomment-387057547
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finding non unique file names that differ only in case gives 262 entries:

```
$ ls -l $(find | sort --ignore-case | uniq --ignore-case --repeated --all-repeated) | wc -l
524
```

This is currently an issue for Darwin.
