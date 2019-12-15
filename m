From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Sun, 15 Dec 2019 06:03:15 +0000
Message-ID: <68035.c565781118@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-565781118
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I realized `desktop-file-utils` has `desktop-file-edit`.

```
desktop-file-edit --set-key=Exec --set-value=\"$exec %U\" $file
```

But it depends on `glib`, and this is just bash. So I guess @symphorien should still prefer this.
