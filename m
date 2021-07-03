From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openttd `nml` and `grfcodec` tools
Date: Sat, 03 Jul 2021 13:22:19 +0000
Message-ID: <85698.c873407489@nixpkgs.nixlore.dev>
In-Reply-To: <85698@nixpkgs.nixlore.dev>
References: <85698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85698#issuecomment-873407489
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, `stdenv.lib` alias has been dropped, so we need to do the following:

1. replace `{ stdenv,` with `{ stdenv, lib,` on the first line 
2. replace `meta = with stdenv.lib; {` with `meta = with lib; {`
