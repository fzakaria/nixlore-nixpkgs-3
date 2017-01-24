From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible2: 2.2.0.0 -> 2.2.1.0
Date: Tue, 24 Jan 2017 11:40:30 +0000
Message-ID: <22056.c274781367@nixpkgs.nixlore.dev>
In-Reply-To: <22056@nixpkgs.nixlore.dev>
References: <22056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22056#issuecomment-274781367
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That means everything using buildPython{Package,Application}, right?

Indeed, everything using that function puts modules in `site-packages` and is thus usable as a library. 
( That was also the issue we had in the past with `prefix PYTHONPATH` instead of `set PYTHONPATH`; if a Python application uses a Python application you don't want to merge their `PYTHONPATH`. )
