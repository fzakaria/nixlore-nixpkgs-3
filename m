From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaPlugins: 1.1.8 -> 1.1.9
Date: Wed, 15 May 2019 04:31:17 +0000
Message-ID: <61268.r237604342@nixpkgs.nixlore.dev>
In-Reply-To: <61268@nixpkgs.nixlore.dev>
References: <61268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61268#pullrequestreview-237604342
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Works for me, but
```
  configureFlags = [
    "--with-alsalconfdir=${placeholder "out"}/etc/alsa/conf.d"
  ];
```
That issue was fixed [upstream](https://git.alsa-project.org/?p=alsa-plugins.git;a=commit;h=2d9f140caa63fbf79d6a0823e293110b97229895) and so these lines should be removed now

cc @ryantm
