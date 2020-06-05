From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq native_compute not working under NixOS
Date: Fri, 05 Jun 2020 08:49:39 +0000
Message-ID: <34657.c639348375@nixpkgs.nixlore.dev>
In-Reply-To: <34657@nixpkgs.nixlore.dev>
References: <34657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34657#issuecomment-639348375
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest applying the `propagatedUserEnvPkg` solution. The conflicts that it creates make complete sense. If you let people install any version of Coq with any version of OCaml in the same environment, you are letting the users get into trouble anyway (e.g. trying to build a plugin without realizing that they need to use `coq.ocaml`, etc.). See also: https://github.com/coq/coq/blob/master/INSTALL.md#ocaml-toolchain-advisory
