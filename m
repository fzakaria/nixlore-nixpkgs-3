From: "uskudnik" <uskudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsung: Add package tsung version 1.7.0
Date: Sun, 16 Sep 2018 19:40:31 +0000
Message-ID: <46577.rc217925404@nixpkgs.nixlore.dev>
In-Reply-To: <46577.rc217325976@nixpkgs.nixlore.dev>
References: <46577@nixpkgs.nixlore.dev> <46577.rc217325976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46577#discussion_r217925404
X-GitHub-Login: uskudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/tsung/default.nix b/pkgs/applications/networking/tsung/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    longDescription = ''
> +      Tsung is a distributed load testing tool. It is protocol-independent and
> +      can currently be used to stress HTTP, WebDAV, SOAP, PostgreSQL, MySQL,
> +      AMQP, MQTT, LDAP and Jabber/XMPP servers.
> +    '';
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.uskudnik ];
> +    priority = 1;

Since this was my first new package I was basing my work on something similar, in this case [`jmeter`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/jmeter/default.nix#L57) and per my understanding of [`meta.priority`](https://nixos.org/nix/manual/#description-1) the non-versioned package should have the highest priority which in this case would be base (latest) package. Though I originally also missed the sentence that default `priority` is 0. :blush: As such, I removed it.
