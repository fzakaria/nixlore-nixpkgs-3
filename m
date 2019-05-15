From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide regulatory.db info via /lib/firmware when supported
Date: Wed, 15 May 2019 08:37:27 +0000
Message-ID: <57053.c492561746@nixpkgs.nixlore.dev>
In-Reply-To: <57053@nixpkgs.nixlore.dev>
References: <57053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57053#issuecomment-492561746
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samdoshi Something like this should work:
```
  boot.extraModprobeConfig = ''
    options cfg80211 ieee80211_regdom="NL"
  '';
```
Admittedly not ideal since it only works at module load time though.
