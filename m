From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager-applet: re-do schema generation
Date: Sun, 29 Dec 2013 14:08:26 +0000
Message-ID: <1391.c31317581@nixpkgs.nixlore.dev>
In-Reply-To: <1391@nixpkgs.nixlore.dev>
References: <1391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1391#issuecomment-31317581
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i surmise it is the collision between evince and nm-applet for the schema file. i agree the earlier situation was more bearable. i actually don't know what the correct fix for the problem would be. let's apply this pull request, it doesn't break anything, which is not already broken yet: the only drawback, is that you can't install evince and nm-applet in the same environment without lowering the priority of the gschema.compiled file for one of the two packages.
