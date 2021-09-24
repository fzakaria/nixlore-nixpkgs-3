From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add versioning
Date: Fri, 24 Sep 2021 15:51:24 +0000
Message-ID: <73405.c926735059@nixpkgs.nixlore.dev>
In-Reply-To: <73405@nixpkgs.nixlore.dev>
References: <73405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73405#issuecomment-926735059
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that syncthing is now using the following format
```
        <versioning type="staggered">
            <param key="cleanInterval" val="3600"></param>
            <param key="maxAge" val="31536000"></param>
            <cleanupIntervalS>3600</cleanupIntervalS>
            <fsPath>~/.cache/syncthing_versioning/calibre</fsPath>
            <fsType>basic</fsType>
        </versioning>
```
This stanza is generated from GUI. The GUI generates xml like this by pull request https://github.com/syncthing/syncthing/pull/7407 .
