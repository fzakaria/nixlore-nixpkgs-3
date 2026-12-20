From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 3.4.3 -> 4.0.0
Date: Sun, 20 Dec 2026 01:36:53 +0000
Message-ID: <603364.c7878367458@nixpkgs.nixlore.dev>
In-Reply-To: <603364@nixpkgs.nixlore.dev>
References: <603364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364#issuecomment-7878367458
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220013653.6hjXAbaz-ey0ZwwmyABckp0he2_7CO22EFcLbnUJMnE@z>

> If not, a restic package option would be nice so that I can replace it with my build.

@tebriel I opted to add `restic` to `immich.passthru`, so you can just override that. It makes it easier to support futo's fork in-tree in the future too (although I think they should upstream their work).

---

I accept renaming suggestions for `ignoreDBConfig`. Some other suggestions I came up with:
- `ignoreDbConfig`
- `ignoreDatabaseConfig`
- `ignore{DB,Db,Database}Settings`
- `forceDeclarative{Settings,Config}`
