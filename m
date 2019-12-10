From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move renames to their appropriate places
Date: Tue, 10 Dec 2019 02:26:45 +0000
Message-ID: <61570.c563606719@nixpkgs.nixlore.dev>
In-Reply-To: <61570@nixpkgs.nixlore.dev>
References: <61570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61570#issuecomment-563606719
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, well I guess renamed options won't show up in the manual. So here's a super fancy way to verify I didn't miss anything:
```bash
git log -p -1 | rg '[+-].*mk.*Module(.*)' -or '$1' | sort | uniq -u
```

Look at the changes of the last commit that do a `mk.*Module`, sort them, only output unique lines -> No lines get returned because all come in pairs adding/removing
