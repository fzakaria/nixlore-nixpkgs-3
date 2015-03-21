From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: a2j_control fails because dbus is not in the python path
Date: Sat, 21 Mar 2015 14:04:00 +0000
Message-ID: <6916.c84347930@nixpkgs.nixlore.dev>
In-Reply-To: <6916@nixpkgs.nixlore.dev>
References: <6916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6916#issuecomment-84347930
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svenkeidel I don't think you can use buildPythonPackage for this one since it actually uses waf for building and installing (rather than the setup.py). How about just wrapping a2j_control with the relevant python modules?
