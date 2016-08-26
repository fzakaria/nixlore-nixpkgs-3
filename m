From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Fri, 26 Aug 2016 14:47:29 +0000
Message-ID: <17902.c242756238@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-242756238
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Adding `++ stdenv.lib.optionals doCheck [ dbus_tools pygobject3 ]` solves the problem, but how come this is only a problem on darwin?
