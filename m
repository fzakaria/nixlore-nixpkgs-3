From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: support adding extra packages to service PATH
Date: Sat, 06 Jan 2018 05:31:37 +0000
Message-ID: <33439.c355724819@nixpkgs.nixlore.dev>
In-Reply-To: <33439@nixpkgs.nixlore.dev>
References: <33439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33439#issuecomment-355724819
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to allow installing plugin-less netdata, we could move the relevant plugins into [split outputs](https://nixos.org/nixpkgs/manual/#chap-multiple-output). Or we could add an `withPythonPlugins` argument for the derivation and delete `$out/libexec/netdata/python.d/` and `$out/libexec/netdata/plugins.d/python.d.plugin` if it is `false`, that way Python will not be in the closure. But IMHO, if the plugins are in the output, they should be working without any additional module configuration.
