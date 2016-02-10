From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams service: init
Date: Wed, 10 Feb 2016 10:56:54 +0000
Message-ID: <12912.c182313996@nixpkgs.nixlore.dev>
In-Reply-To: <12912@nixpkgs.nixlore.dev>
References: <12912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12912#issuecomment-182313996
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about that too, but it seemed to me that it would be too much boilerplate copied between different services. Some I know of that need DH parameters are Postfix, ejabberd, nginx and OpenVPN -- I also have a real-world configuration that needs four different generated parameters for different services.

EDIT: On the other hand, each service requires different configuration options that can be set by respective services automatically if we take "copy-for-each-service" route...
