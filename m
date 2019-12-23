From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: init at 0.6.1
Date: Mon, 23 Dec 2019 04:02:25 +0000
Message-ID: <75897.c568346354@nixpkgs.nixlore.dev>
In-Reply-To: <75897@nixpkgs.nixlore.dev>
References: <75897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75897#issuecomment-568346354
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kjuvi I've added options to configure wingpanel and switchboard plugins #76116. 

But you can still build
```
with import ./. {};

pantheon.wingpanel-with-indicators.override {
  indicators = [ monitor ];
};
```

Note that without the prior PR it will be the only indicator in wingpanel.
