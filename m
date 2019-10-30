From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin-node cannot start
Date: Wed, 30 Oct 2019 09:51:45 +0000
Message-ID: <70930.c547820687@nixpkgs.nixlore.dev>
In-Reply-To: <70930@nixpkgs.nixlore.dev>
References: <70930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70930#issuecomment-547820687
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

temporary workaround for nixos1909

for munin-node:
<pre>
nixpkgs.config.packageOverrides = super: { # perl 5.30 breaks plugins
  munin = super.munin.override {perlPackages = super.perl528Packages;};
};
</pre>

munin-cron needs one more workaround:
<pre>
nixpkgs.config.packageOverrides = super:
  let
    nixpkgs1903 = builtins.fetchTarball {
      url = https://nixos.org/channels/nixos-19.03/nixexprs.tar.xz;
    };
  in
    { # perl 5.30 breaks plugins
      rrdtool = (import nixpkgs1903 {}).rrdtool;
    };
</pre>

both munin-node and munin-cron should have a package option
