From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zoneminder: init at 1.32.3 and add NixOS module
Date: Wed, 16 Jan 2019 00:38:46 +0000
Message-ID: <53495.c454606523@nixpkgs.nixlore.dev>
In-Reply-To: <53495@nixpkgs.nixlore.dev>
References: <53495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53495#issuecomment-454606523
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you look at all into declarative camera configuration

I thought about it, but didn't look into it. ZM is a bit of a mess where some things are defined at compile time, some things can be overridden using config files and most things are in the database. 

The way to do cameras would be to define them in an attrset and generate the required sql (I understand mysql understands some variation of UPSERT).

I thought it was more important to get it out there first.  We can always add features!
