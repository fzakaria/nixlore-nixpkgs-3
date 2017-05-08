From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: enableSSL description: clarify that HTTP is disabled; #25533
Date: Mon, 08 May 2017 09:48:13 +0000
Message-ID: <25604.c299822827@nixpkgs.nixlore.dev>
In-Reply-To: <25604@nixpkgs.nixlore.dev>
References: <25604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25604#issuecomment-299822827
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz, @fadenb and me have talked about this already. We are leaning towards deprecating `enableSSL` and having three instead of the two existing options (including `forceSSL`)

The options would be:
 - `addSSL`: new value adding a second identical vhost with SSL enabled
 - `onlySSL`: current `enableSSL`
 - `forceSSL`: as defined currently

We haven't had the time to implement this, so if someone beats us to it feel free to go ahead :)
