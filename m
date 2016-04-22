From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facetimehd: Only unload module if it is loaded
Date: Fri, 22 Apr 2016 03:04:47 +0000
Message-ID: <14883.c213224030@nixpkgs.nixlore.dev>
In-Reply-To: <14883@nixpkgs.nixlore.dev>
References: <14883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14883#issuecomment-213224030
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed the change to use `modprobe -r`.

You could be right, that this shouldn't stop powerDown commands. I don't like to paper over potential errors though, and can imagine myself being frustrated by the unit "passing" but not actually doing what it advertises.

I wonder though if really important things should be running in their own unit, with the same wantedBy / before declarations?
