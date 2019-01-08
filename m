From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 08 Jan 2019 00:06:06 +0000
Message-ID: <50209.c452127062@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-452127062
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 yeah sure! Since then I have tested the malleability of the setup process by making it run on CentOS/RHEL/Fedora. Dev environment: https://github.com/zulip/zulip/pull/11004 (finished, but most of the commits are rebased into upstream instead of merged), production environment: https://github.com/zulip/zulip/pull/11091 (wip).

The production setup has a lot of assumption with the path of postgresql config. I was told to start from porting dev env first as a checkpoint, then prod env. The dev setup has less assumption about the FHS structure, but still store pip/npm/node/emoji caches in `/srv/`.
You can make the skeleton (via `buildFHSUserEnv` for now?) and I can fill in the details since at this point I have touched all the relevant files. For dev env, IIRC, most of it consists of installing the relevant packages and making sure the services are enabled.
