From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vint: init at 0.3.11
Date: Sat, 11 Feb 2017 12:41:58 +0000
Message-ID: <22497.c279141498@nixpkgs.nixlore.dev>
In-Reply-To: <22497@nixpkgs.nixlore.dev>
References: <22497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497#issuecomment-279141498
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 
I couldnt just rename the tests since they were not a part of the vim-vint package (unless I modified pathlib in python-packages.nix, which maybe is permissible?). So instead, I used python3 which has pathlib as part of the standard library.

Now I got some new errors for OSX: [`SSL: CERTIFICATE_VERIFY_FAILED`](https://travis-ci.org/NixOS/nixpkgs/jobs/200632649). This seems to be related to https://github.com/NixOS/nix/issues/921. I amended this by putting in the dependencies as buildInputs.
