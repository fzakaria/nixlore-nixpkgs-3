From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Wed, 04 Mar 2020 05:07:46 +0000
Message-ID: <81327.c594329734@nixpkgs.nixlore.dev>
In-Reply-To: <81327@nixpkgs.nixlore.dev>
References: <81327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81327#issuecomment-594329734
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli What's the rationale for hardcoding tty1 here? I was under the impression we could leave the name as `cage@` and allow users to set whichever tty they wanted.

The previous PR was also hardcoding to tty1, it just used a template unit (which caused it to try to spin up `cage@graphical.service` too) - see https://github.com/NixOS/nixpkgs/pull/80561/files#r384777860 for why I removed the template unit.
