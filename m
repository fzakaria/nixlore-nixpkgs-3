From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 18 May 2017 08:25:28 +0000
Message-ID: <25610.c302336251@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#issuecomment-302336251
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I've implemented the changes outlined above, all seems to work good.  

One weird side affect of changing to using `serviceConfig.ExecStartPre/Post` is that now every time the service is started... it seems to create a `'$HOME'` directory in the user's home directory, so for me that's:  
`/home/cmacrae/'$HOME'`  

I'm guessing this is a result of using `mkdir -p %h/keybase` (`%h/keybase` now being the default `mountPoint` value).
