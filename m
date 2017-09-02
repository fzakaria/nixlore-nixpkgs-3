From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: principial linking problems when putting static and dynamic libraries into different directories
Date: Sat, 02 Sep 2017 10:24:23 +0000
Message-ID: <12085.c326735703@nixpkgs.nixlore.dev>
In-Reply-To: <12085@nixpkgs.nixlore.dev>
References: <12085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12085#issuecomment-326735703
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emscripten also only produces static archives, except its archives are meant to be `.bc`, naming them `.a` confuses things. Right now the current emscripten toolchain on nixpkgs puts its output as `.a` in the static directories. https://github.com/NixOS/nixpkgs/pull/16208
