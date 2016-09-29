From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add user target support
Date: Thu, 29 Sep 2016 08:39:40 +0000
Message-ID: <19069.r2092651@nixpkgs.nixlore.dev>
In-Reply-To: <19069@nixpkgs.nixlore.dev>
References: <19069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19069#pullrequestreview-2092651
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about the other three. They are already available as unitOptions.
What do we gain by abstracting every option that is supported by systemd and rebuilding it's configuration parser, despite of additional maintenance?

(here)[https://github.com/NixOS/nixpkgs/pull/18320#r77526514] @edolstra suggested to even remove the type checking.

Imo the abstraction would be helpful if we supported another service supervisor, and that supervisor also supported the abstracted options. I don't even know if any one other than systemd supports `RefuseManualStart`... 

For `documentation` I think it's ok becaues it's a very common option... I know this is a very subjective line I draw here :wink:
