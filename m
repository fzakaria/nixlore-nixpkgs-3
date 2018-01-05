From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocaml-modules/dtoa: disable hardening (strictoverflow) on darwin
Date: Fri, 05 Jan 2018 09:19:47 +0000
Message-ID: <33443.c355508245@nixpkgs.nixlore.dev>
In-Reply-To: <33443@nixpkgs.nixlore.dev>
References: <33443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33443#issuecomment-355508245
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. While you are cleaning the `dtoa` derivation, may you also:

 -  drop the `createFindlibDestdir` attribute which is not used;
 -  drop `ounit` from the build inputs or enable the tests (`checkPhase = "jbuilder runtest"`).
