From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] init: Pebble sdk at 4.5
Date: Fri, 23 Feb 2018 20:46:15 +0000
Message-ID: <35083.c368133670@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083#issuecomment-368133670
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Thanks for all the feedback; I think I've addressed it all, along with a couple other minor cleanups.  Two areas I'd appreciate feedback:

- It looks like libpebble and peewee don't put their tests in the pypi distribution; I'm not entirely sure whether it's better to be simple and disable the tests, or pull the source from github and enable them

- progressbar2 version 3 made some breaking changes, so I'm building progressbar2 version 2.7.3 (the latest 2.x version I could find).  I'm not sure if that should be in pebble-libs or if I should add it to python-packages in case other packages also need it.
