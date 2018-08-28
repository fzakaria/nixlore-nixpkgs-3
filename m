From: "kenogo" <kenogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Tue, 28 Aug 2018 13:17:20 +0000
Message-ID: <45662.c416580280@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-416580280
X-GitHub-Login: kenogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because the file `python-with-gtk` calls `/nix/store/...-python3-3.6.6-env/bin/python` without passing parameters at the end. So all that was needed was adding `echo " \"\$@\"" >> $out/bin/python-with-gtk`, and adding `-n` to the previous `echo`.
