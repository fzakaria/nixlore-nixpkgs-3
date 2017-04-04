From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Replace Network-interfaces.target
Date: Tue, 04 Apr 2017 12:52:16 +0000
Message-ID: <18491.c291489989@nixpkgs.nixlore.dev>
In-Reply-To: <18491@nixpkgs.nixlore.dev>
References: <18491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18491#issuecomment-291489989
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also worried about the use of `partOf = [ "network-setup.service" ]` in various units, which means that stopping network-setup.service during switch-to-configuration will kill all statically configured networking interfaces. (See https://github.com/NixOS/nixops/issues/640, though there the dependent units are also stopped directly.)
