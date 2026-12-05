From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/freshrss: add Apache and OIDC support
Date: Sat, 05 Dec 2026 15:16:11 +0000
Message-ID: <595963.rc4811623490@nixpkgs.nixlore.dev>
In-Reply-To: <595963.patch.be74dc0e4382@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev> <595963.patch.be74dc0e4382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963#discussion_r4811623490
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205151611.SS9Vxu2RatlOUiqap3i4ebk1IAspRNQryKLQZuA4uZ0@z>

> diff --git a/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix b/pkgs/servers/http/apache-modules/mod_auth_openidc/default.nix

I don't expect the auto-update bot to be able to update this as-is.

I think it would get auto-updated if put in the apacheHttpdPackages (pkgs/servers/http/apache-modules/) though.  
Repology matches nixpkgs Apache modules under that attribute set, in by-name it won't be linked to apmod:auth-openidc and the update bot won't pick up updates. It also builds the module against the matching httpd if placed there instead.

Please move this to apacheHttpdPackages.
