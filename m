From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Thu, 10 Oct 2019 15:46:09 +0000
Message-ID: <70910.c540649090@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-540649090
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A lot of users cannot switch to TF 2.0's compat mode.

Why is that? If I understand the release notes correctly (I haven't tested this yet) you should be able to just set the environment variable `TF2_BEVHAVIOR=0` and have it act like tf1.

Keeping multiple versions with python is not simple, since the python interpreter will not be able to deal with different versions. Also there would need to be duplicates for all reverse deps etc.
